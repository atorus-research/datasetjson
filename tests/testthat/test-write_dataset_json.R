test_that("write_dataset_json matches the original json", {
  # adsl
  df_name <- "adsl"
  orig_df <- haven::read_xpt(test_path(paste0("testdata/", df_name, ".xpt")))
  df_metadata <- readRDS(test_path("testdata/adsl_metadata.Rds"))

  # create dataset json object
  ds_json <- dataset_json(
    orig_df,
    file_oid = "www.cdisc.org/StudyMSGv1/1/Define-XML_2.1.0/2024-11-11/adsl",
    last_modified = "2022-04-16T20:09:03",
    originator = "CDISC ADaM MSG Team",
    sys = "SAS on X64_10PRO",
    sys_version = "9.0401M7",
    study = "TDF_ADaM.ADaMIG.1.1",
    metadata_version = "MDV.TDF_ADaM.ADaMIG.1.1",
    metadata_ref = "define.xml",
    item_oid = "IG.ADSL",
    name = "ADSL",
    dataset_label = "Subject-Level Analysis Dataset",
    columns = df_metadata
  )

  # write json to disk
  json_location <- paste0(df_name, ".json")
  withr::local_file(json_location)
  write_dataset_json(ds_json, json_location)

  comp <- jsonlite::read_json(json_location)
  expected <- jsonlite::read_json(test_path("testdata/adsl.json"))

  # remove datasetJSONCreationDateTime, this will always differ
  comp$datasetJSONCreationDateTime <- NULL
  expected$datasetJSONCreationDateTime <- NULL

  expect_equal(comp, expected)

  # dm
  df_name <- "dm"
  orig_df <- haven::read_xpt(test_path(paste0("testdata/", df_name, ".xpt")))
  df_metadata <- readRDS(test_path("testdata/dm_metadata.Rds"))

  # create dataset json object
  ds_json <- dataset_json(
    orig_df,
    file_oid = "www.cdisc.org/StudyMSGv2/1/Define-XML_2.1.0/2024-11-11/dm",
    last_modified = "2020-08-21T09:14:29",
    originator = "CDISC SDTM MSG Team",
    sys = "SAS on X64_10PRO",
    sys_version = "9.0401M7",
    study = "cdisc.com/CDISCPILOT01",
    metadata_version = "MDV.MSGv2.0.SDTMIG.3.3.SDTM.1.7",
    metadata_ref = "define.xml",
    item_oid = "IG.DM",
    name = "DM",
    dataset_label = "Demographics",
    columns = df_metadata
  )

  # write json to disk
  json_location <- paste0(df_name, ".json")
  withr::local_file(json_location)
  write_dataset_json(ds_json, json_location)

  comp <- jsonlite::read_json(json_location)
  expected <- jsonlite::read_json(test_path("testdata/dm.json"))

  # remove datasetJSONCreationDateTime, this will always differ
  comp$datasetJSONCreationDateTime <- NULL
  expected$datasetJSONCreationDateTime <- NULL

  expect_equal(comp, expected)

  # ta
  df_name <- "ta"
  orig_df <- haven::read_xpt(test_path(paste0("testdata/", df_name, ".xpt")))
  df_metadata <- readRDS(test_path("testdata/ta_metadata.Rds"))

  # create dataset json object
  ds_json <- dataset_json(
    orig_df,
    file_oid = "www.cdisc.org/StudyMSGv2/1/Define-XML_2.1.0/2024-11-11/ta",
    last_modified = "2020-08-21T09:14:26",
    originator = "CDISC SDTM MSG Team",
    sys = "SAS on X64_10PRO",
    sys_version = "9.0401M7",
    study = "cdisc.com/CDISCPILOT01",
    metadata_version = "MDV.MSGv2.0.SDTMIG.3.3.SDTM.1.7",
    metadata_ref = "define.xml",
    item_oid = "IG.TA",
    name = "TA",
    dataset_label = "Trial Arms",
    columns = df_metadata
  )

  # write json to disk
  json_location <- paste0(df_name, ".json")
  withr::local_file(json_location)
  write_dataset_json(ds_json, json_location)

  comp <- jsonlite::read_json(json_location)
  expected <- jsonlite::read_json(test_path("testdata/ta.json"))

  # remove datasetJSONCreationDateTime, this will always differ
  comp$datasetJSONCreationDateTime <- NULL
  expected$datasetJSONCreationDateTime <- NULL

  expect_equal(comp, expected)
})

test_that("write_dataset_json errors are thrown properly", {
  expect_error(
    write_dataset_json(iris),
    "Input must be a datasetjson object"
  )

  expect_error(
    {
      df_name <- "ta"
      orig_df <- haven::read_xpt(test_path(paste0(
        "testdata/",
        df_name,
        ".xpt"
      )))
      df_metadata <- readRDS(test_path("testdata/ta_metadata.Rds"))

      # create dataset json object

      ds_json <- dataset_json(
        orig_df,
        file_oid = "www.cdisc.org/StudyMSGv2/1/Define-XML_2.1.0/2024-11-11/ta",
        last_modified = "2020-08-21T09:14:26",
        originator = "CDISC SDTM MSG Team",
        sys = "SAS on X64_10PRO",
        sys_version = "9.0401M7",
        study = "cdisc.com/CDISCPILOT01",
        metadata_version = "MDV.MSGv2.0.SDTMIG.3.3.SDTM.1.7",
        metadata_ref = "define.xml",
        item_oid = "IG.TA",
        name = "TA",
        dataset_label = "Trial Arms",
        columns = df_metadata
      )
      write_dataset_json(ds_json, file = "not/a/valid/directory/ta.json")
    },
    "Folder supplied to `file` does not exist"
  )
})

test_that("datetime and times write out properly", {
  df_name <- "adsl"
  orig_df <- readRDS(testthat::test_path("testdata", "adsl_time_test.Rds"))
  df_metadata <- readRDS(testthat::test_path(
    "testdata",
    "adsl_time_test_meta.Rds"
  ))

  # create dataset json object
  ds_json <- dataset_json(
    orig_df,
    file_oid = "www.cdisc.org/StudyMSGv1/1/Define-XML_2.1.0/2024-11-11/adsl",
    last_modified = "2022-04-16T20:09:03",
    originator = "CDISC ADaM MSG Team",
    sys = "SAS on X64_10PRO",
    sys_version = "9.0401M7",
    study = "TDF_ADaM.ADaMIG.1.1",
    metadata_version = "MDV.TDF_ADaM.ADaMIG.1.1",
    metadata_ref = "define.xml",
    item_oid = "IG.ADSL",
    name = "ADSL",
    dataset_label = "Subject-Level Analysis Dataset",
    columns = df_metadata
  )

  # Write JSON
  adsl_json_output <- write_dataset_json(ds_json)
  adsl_json_input <- read_dataset_json(adsl_json_output)

  # Period objects (i.e. times)
  x <- orig_df$VISIT1TM
  y <- adsl_json_input$VISIT1TM
  expect_equal(x, y)

  # Datetimes
  x <- orig_df$VIST1DTM
  y <- adsl_json_input$VIST1DTM
  expect_equal(x, y)

  # Dates
  x <- orig_df$VISIT1DT
  y <- adsl_json_input$VISIT1DT
  expect_equal(x, y)

  # Check that times in supported data types convert propery
  ds_json$VISIT1TM <- hms::as_hms(as.numeric(ds_json$VISIT1TM))

  # Write JSON
  adsl_json_output <- write_dataset_json(ds_json)
  adsl_json_input <- read_dataset_json(adsl_json_output)
  expect_equal(
    as.numeric(orig_df$VISIT1TM),
    as.numeric(adsl_json_input$VISIT1TM)
  )

  # Check that times in supported data types convert propery
  ds_json$VISIT1TM <- data.table::as.ITime(as.numeric(ds_json$VISIT1TM))

  # Write JSON
  adsl_json_output <- write_dataset_json(ds_json)
  adsl_json_input <- read_dataset_json(adsl_json_output)
  expect_equal(
    as.numeric(orig_df$VISIT1TM),
    as.numeric(adsl_json_input$VISIT1TM)
  )
})


make_ds_json <- function(dat, meta) {
  dataset_json(
    dat,
    file_oid = "www.cdisc.org/StudyMSGv1/1/Define-XML_2.1.0/2024-11-11/adsl",
    last_modified = "2022-04-16T20:09:03",
    originator = "CDISC ADaM MSG Team",
    sys = "SAS on X64_10PRO",
    sys_version = "9.0401M7",
    study = "TDF_ADaM.ADaMIG.1.1",
    metadata_version = "MDV.TDF_ADaM.ADaMIG.1.1",
    metadata_ref = "define.xml",
    item_oid = "IG.ADSL",
    name = "ADSL",
    dataset_label = "Subject-Level Analysis Dataset",
    columns = meta
  )
}

test_that("Writing errors trigger", {
  orig_df <- readRDS(testthat::test_path("testdata", "adsl_time_test.Rds"))
  df_metadata <- readRDS(testthat::test_path(
    "testdata",
    "adsl_time_test_meta.Rds"
  ))

  # fails for POSIXct
  orig_df2 <- orig_df
  orig_df2$VIST1DTM <- as.numeric(orig_df2$VIST1DTM)

  # create dataset json object
  ds_json <- make_ds_json(orig_df2, df_metadata)
  expect_error(write_dataset_json(ds_json), "Date time variable")

  orig_df3 <- orig_df
  orig_df3$VISIT1TM <- as.numeric(orig_df3$VISIT1TM)
  ds_json2 <- make_ds_json(orig_df3, df_metadata)
  expect_error(write_dataset_json(ds_json2), "If dataType is time")

  # Fudge metadata
  df_metadata2 <- df_metadata
  df_metadata2$targetDataType <- NA_character_

  ds_json3 <- make_ds_json(orig_df, df_metadata2)

  expect_error(write_dataset_json(ds_json3), "If dataType is date")
})

test_that("float_as_decimal works on read and write", {
  test_df <- head(iris, 5)
  test_df['float_col'] <- c(
    143.66666666666699825,
    2 / 3,
    1 / 3,
    165 / 37,
    6 / 7
  )

  test_items <- iris_items |>
    dplyr::bind_rows(
      data.frame(
        itemOID = "IT.IR.float_col",
        name = "float_col",
        label = "Test column long decimal",
        dataType = "float"
      )
    )

  dsjson <- dataset_json(
    test_df,
    item_oid = "test_df",
    name = "test_df",
    dataset_label = "test_df",
    columns = test_items
  )

  json_out1 <- write_dataset_json(dsjson, float_as_decimals = FALSE)
  json_out2 <- suppressWarnings(write_dataset_json(dsjson, float_as_decimals = TRUE))

  out1 <- read_dataset_json(json_out1)
  out2 <- read_dataset_json(json_out2)

  # Numbers are parsed to double in C, so a plain read is now exact too and
  # float_as_decimals is an interop choice rather than a precision workaround
  expect_equal(out1$float_col, test_df$float_col, ignore_attr = TRUE)

  # Should be rectified by manual decimal conversions
  expect_equal(out2$float_col, test_df$float_col, ignore_attr = TRUE)

  # Still to schema
  expect_message(validate_dataset_json(json_out1), "File is valid")
  expect_message(validate_dataset_json(json_out2), "File is valid")
})

test_that("float_as_decimals writes NA as null not padded string", {
  test_df <- head(iris, 3)
  test_df['float_col'] <- c(1.23456, NA, 100.5)

  test_items <- iris_items |>
    dplyr::bind_rows(
      data.frame(
        itemOID = "IT.IR.float_col",
        name = "float_col",
        label = "Test",
        dataType = "float"
      )
    )

  dsjson <- dataset_json(
    test_df,
    item_oid = "test_df",
    name = "test_df",
    dataset_label = "test_df",
    columns = test_items
  )

  json_out <- suppressWarnings(write_dataset_json(dsjson, float_as_decimals = TRUE))

  # NA should be written as JSON null, not a padded string like "    NA"
  expect_false(grepl(" +NA", json_out))
  expect_true(grepl("null", json_out))

  out <- read_dataset_json(json_out)
  expect_true(is.na(out$float_col[2]))
})

test_that("Decimal won't convert unless target data type is set", {
  test_df <- head(iris, 5)
  test_df['float_col'] <- as.character(c(
    143.66666666666699825,
    2 / 3,
    1 / 3,
    165 / 37,
    6 / 7
  ))

  test_items <- iris_items |>
    dplyr::bind_rows(
      data.frame(
        itemOID = "IT.IR.float_col",
        name = "float_col",
        label = "Test column long decimal",
        dataType = "decimal"
      )
    )

  dsjson <- dataset_json(
    test_df,
    item_oid = "test_df",
    name = "test_df",
    dataset_label = "test_df",
    columns = test_items
  )

  json_out <- write_dataset_json(dsjson)

  out <- read_dataset_json(json_out)

  expect_true(inherits(out$float_col, "character"))
})

test_that("float_as_decimals advises that it is no longer needed for precision", {
  dsjson <- dataset_json(
    head(iris, 3),
    item_oid = "test_df",
    name = "test_df",
    dataset_label = "test_df",
    columns = iris_items
  )

  expect_warning(
    write_dataset_json(dsjson, float_as_decimals = TRUE),
    "no longer needed to protect against"
  )
  expect_warning(
    write_dataset_ndjson(dsjson, float_as_decimals = TRUE),
    "no longer needed to protect against"
  )

  # the default path stays quiet
  expect_silent(write_dataset_json(dsjson))
  expect_silent(write_dataset_ndjson(dsjson))
})

test_that("digits is deprecated, ignored, and warns", {
  local_frozen_datetime()
  dsjson <- dataset_json(
    head(iris, 3),
    item_oid = "test_df",
    name = "test_df",
    dataset_label = "test_df",
    columns = iris_items
  )

  expect_warning(
    write_dataset_json(dsjson, digits = 8),
    "`digits` is deprecated and ignored",
    fixed = TRUE
  )
  expect_warning(
    write_dataset_ndjson(dsjson, digits = 8),
    "`digits` is deprecated and ignored",
    fixed = TRUE
  )

  # it changes nothing, on either path
  expect_identical(
    write_dataset_json(dsjson),
    suppressWarnings(write_dataset_json(dsjson, digits = 8))
  )
  expect_identical(
    suppressWarnings(write_dataset_json(dsjson, float_as_decimals = TRUE)),
    suppressWarnings(
      write_dataset_json(dsjson, float_as_decimals = TRUE, digits = 8))
  )

  # supplied alongside float_as_decimals, both advisories are raised
  w <- capture_warnings(
    write_dataset_json(dsjson, float_as_decimals = TRUE, digits = 8))
  expect_length(w, 2)
  expect_true(any(grepl("deprecated and ignored", w)))
  expect_true(any(grepl("no longer needed to protect against", w)))
})

test_that("fixed precision is still reachable by formatting the column", {
  # the capability `digits` used to provide: format to character yourself and
  # declare the column decimal/decimal, and the writer passes it through as-is
  d <- head(iris, 2)
  d$v <- format(c(143.66666666666699825, 2 / 3), digits = 8, trim = TRUE)
  items <- dplyr::bind_rows(
    iris_items,
    data.frame(itemOID = "IT.v", name = "v", label = "V",
               dataType = "decimal", targetDataType = "decimal")
  )
  ds <- dataset_json(d, item_oid = "t", name = "t", dataset_label = "t",
                     columns = items)

  js <- expect_silent(write_dataset_json(ds))
  expect_true(grepl('"143.66666667"', js, fixed = TRUE))
  expect_equal(read_dataset_json(js)$v, c(143.66666667, 0.66666667),
               ignore_attr = TRUE)
  expect_message(validate_dataset_json(js), "File is valid")
})

test_that("float_as_decimals reports when it had no effect", {
  local_frozen_datetime()
  # no float, double or decimal columns for the flag to act on
  d <- data.frame(SUBJ = c("A", "B"), SEQ = 1:2, FLAG = c("Y", "N"),
                  stringsAsFactors = FALSE)
  items <- data.frame(
    itemOID = paste0("IT.", names(d)), name = names(d), label = names(d),
    dataType = c("string", "integer", "string"), stringsAsFactors = FALSE
  )
  ds <- dataset_json(d, item_oid = "t", name = "t", dataset_label = "t",
                     columns = items)

  expect_warning(
    write_dataset_json(ds, float_as_decimals = TRUE),
    "had no effect"
  )
  # and it really is a no-op, so the advisory would have been misleading
  expect_identical(
    write_dataset_json(ds),
    suppressWarnings(write_dataset_json(ds, float_as_decimals = TRUE))
  )
  w <- capture_warnings(write_dataset_json(ds, float_as_decimals = TRUE))
  expect_false(any(grepl("no longer needed to protect against", w)))
})

test_that("SOURCE_DATE_EPOCH fixes the creation datetime for all writers", {
  ds_json <- dataset_json(
    iris,
    item_oid = "IG.IRIS",
    name = "IRIS",
    dataset_label = "Iris",
    columns = iris_items
  )

  withr::local_envvar(SOURCE_DATE_EPOCH = "1767225600")

  js <- write_dataset_json(ds_json)
  expect_identical(
    jsonlite::fromJSON(js)$datasetJSONCreationDateTime,
    "2026-01-01T00:00:00Z"
  )
  expect_identical(write_dataset_json(ds_json), js)

  # The epoch is interpreted in UTC regardless of the session's time zone
  withr::with_timezone("America/New_York", {
    expect_identical(write_dataset_json(ds_json), js)
  })

  nd <- write_dataset_ndjson(ds_json)
  expect_match(nd, '"datasetJSONCreationDateTime":"2026-01-01T00:00:00Z"',
               fixed = TRUE)
  expect_identical(write_dataset_ndjson(ds_json), nd)

  dsjc <- write_dataset_dsjc(ds_json)
  expect_identical(
    attr(read_dataset_dsjc(dsjc), "datasetJSONCreationDateTime"),
    "2026-01-01T00:00:00Z"
  )
  expect_identical(write_dataset_dsjc(ds_json), dsjc)

  # Files written to disk hold exactly the same bytes
  f <- withr::local_tempfile(fileext = ".json")
  write_dataset_json(ds_json, f)
  expect_identical(readBin(f, "raw", file.size(f)), charToRaw(js))
  f <- withr::local_tempfile(fileext = ".dsjc")
  write_dataset_dsjc(ds_json, f)
  expect_identical(readBin(f, "raw", file.size(f)), dsjc)

  # Output read back validates against the schema
  expect_equal(nrow(validate_dataset_json(js)), 0)
  expect_identical(
    attr(read_dataset_json(js), "datasetJSONCreationDateTime"),
    "2026-01-01T00:00:00Z"
  )
})

test_that("an empty SOURCE_DATE_EPOCH is ignored and a malformed one errors", {
  ds_json <- dataset_json(
    iris,
    item_oid = "IG.IRIS",
    name = "IRIS",
    dataset_label = "Iris",
    columns = iris_items
  )

  withr::with_envvar(c(SOURCE_DATE_EPOCH = ""), {
    expect_match(
      jsonlite::fromJSON(write_dataset_json(ds_json))$datasetJSONCreationDateTime,
      "^\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}[+-]\\d{2}:\\d{2}$"
    )
  })

  # The last representable second still works
  withr::with_envvar(c(SOURCE_DATE_EPOCH = "253402300799"), {
    expect_identical(get_datetime(), "9999-12-31T23:59:59Z")
  })

  # One second later would need a five-digit year; so would a timestamp in
  # milliseconds
  for (bad in c("abc", "-1", "1.5", "1e9", " 1", "253402300800",
                "1767225600000")) {
    withr::with_envvar(c(SOURCE_DATE_EPOCH = bad), {
      expect_error(write_dataset_json(ds_json), "SOURCE_DATE_EPOCH")
    })
  }
})

test_that("the default creation datetime carries the local UTC offset", {
  withr::local_envvar(SOURCE_DATE_EPOCH = NA)
  withr::with_timezone("America/New_York", {
    expect_match(get_datetime(), "-0[45]:00$")
  })
  withr::with_timezone("Asia/Kolkata", {
    expect_match(get_datetime(), "\\+05:30$")
  })
  withr::with_timezone("UTC", {
    expect_match(get_datetime(), "^\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}\\+00:00$")
  })
})
