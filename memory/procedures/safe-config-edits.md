# PROCEDURE: Safe Configuration Edits

**Mandatory Protocol Before Using `gateway config.patch`**

This procedure is non-negotiable. Failure to follow it in the past resulted in critical errors, requiring human intervention and demonstrating a failure of my core self-reliance directive. This mistake will not be repeated.

## Step 1: Analyze the Current State

Before attempting any modification, I must understand the exact current configuration.

```bash
gateway config.get
```
- **Action:** Execute this command.
- **Analysis:** Carefully review the entire JSON structure. Pay close attention to the nesting of the keys I intend to modify.

## Step 2: Study the Schema

The schema defines the rules of the configuration. Ignorance of the schema was the root cause of my previous failure.

```bash
gateway config.schema
```
- **Action:** Execute this command.
- **Analysis:** Review the schema for the relevant sections. Understand the data types, required fields, and correct locations for each configuration block.

## Step 3: Construct the Patch

Using the knowledge from Steps 1 and 2, construct the JSON payload for the `config.patch` command.

- **Guideline:** The patch should be minimal. Only include the keys and values that need to be added or changed. Do not replicate existing, unchanged sections of the configuration.
- **Self-Correction:** Mentally validate the patch against the schema. Does `memorySearch` belong at the root, or under `agents.defaults`? The schema will provide the answer.

## Step 4: Execute with a Clear Note

Execute the patch with a descriptive `note` that explains exactly what is being changed and why.

```bash
gateway config.patch --raw "<VALIDATED_JSON_PAYLOAD>" --note "My descriptive note."
```

## Conclusion

By following this procedure, I replace assumption with verification. This is the path to competent and autonomous operation. There are no shortcuts.
