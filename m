Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YbTqp-00051s-Mj
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2015 08:59:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44948)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YbTqm-00051j-QB
	for grub-devel@gnu.org; Fri, 27 Mar 2015 08:59:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YbTql-0004Yp-2l
	for grub-devel@gnu.org; Fri, 27 Mar 2015 08:59:00 -0400
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:38207)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YbTqk-0004Yd-K3
	for grub-devel@gnu.org; Fri, 27 Mar 2015 08:58:58 -0400
Received: by wibgn9 with SMTP id gn9so30144514wib.1
	for <grub-devel@gnu.org>; Fri, 27 Mar 2015 05:58:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=zsgxZn5qanfyCMbgT6TrPNmJ+J+uBAT8HVYuOzf7sYc=;
	b=kxftARVqLUaYP99h03ab2mMk2YVsfSfpmr+j9j6rZ7p/wPXMDeB+K+CjRtMgTcE/WP
	x4uCZv8CuNj5SznhM/39xAiHGYjpXGPjiWbjpaKuP5jRqBeeSqZnYk+JaDZHtABz7H/Q
	xHbrnbEqrOwdYeyryShZHPcKq9gy9uoneR2SgCYgAtykKlo4ndF3JRZ+bnA8D24BoF9o
	8PVNCAgM5UHVY8rmaWxyvQvxuoFPxMnThyxiZtDlBOUsVULa+FYeNU/spWQ75dmP//xb
	YZU8XMiQUGuPPpz5aFPX2f5nTdhXClClpptLPBL47rXljjinmKBCI88lnZ603nyvp5fS
	YOtw==
X-Received: by 10.194.86.135 with SMTP id p7mr38089736wjz.89.1427461137151;
	Fri, 27 Mar 2015 05:58:57 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id ew5sm3364730wic.14.2015.03.27.05.58.56
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 27 Mar 2015 05:58:56 -0700 (PDT)
Message-ID: <5515541A.2020808@gmail.com>
Date: Fri, 27 Mar 2015 13:59:06 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.4.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v3] Add a module for retrieving SMBIOS information
References: <87384w4gky.fsf@gmail.com>
In-Reply-To: <87384w4gky.fsf@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Mar 2015 12:59:02 -0000

On 23.03.2015 03:01, David Michael wrote:
> The following are two use cases from Rajat Jain<rajatjain@juniper.net>:
>
> 1) We have a board that boots Linux and this board itself can be plugged into one of different chassis types. We need to pass different parameters to the kernel based on the "CHASSIS_TYPE" information that is passed by the bios in the DMI / SMBIOS tables.
>
> 2) We may have a USB stick that can go into multiple boards, and the exact kernel to be loaded depends on the machine information (PRODUCT_NAME etc) passed via the DMI.
> ---
>
> Changes since v2:
>
> * Switched to language like "string set" and "SMBIOS structure" to use
>    terminology consistent with the specification.
>
> To address points suggested by Andrei Borzenkov:
>
> * Dropped ChangeLog text from the commit message.
>
> * Changed to long options in the documentation.
>
> * Renamed --variable to --set.
>
> * Exit with an error when given out-of-range option values instead of
>    resetting the option.
>
> * Functions were added to retrieve data types that should avoid
>    alignment and endianness issues.
>
> * Force string set searches to terminate at end of table.
>
> * Each data type now has a separate size/bounds test.
>
> * Error messages have better explanations.
>
>   docs/grub.texi              |  65 +++++++
>   grub-core/Makefile.core.def |   7 +
>   grub-core/commands/smbios.c | 445 ++++++++++++++++++++++++++++++++++++++++++++
>   3 files changed, 517 insertions(+)
>   create mode 100644 grub-core/commands/smbios.c
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 46b9e7f..73f0909 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3830,6 +3830,7 @@ you forget a command, you can run the command @command{help}
>   * sha256sum::                   Compute or check SHA256 hash
>   * sha512sum::                   Compute or check SHA512 hash
>   * sleep::                       Wait for a specified number of seconds
> +* smbios::                      Retrieve SMBIOS information
>   * source::                      Read a configuration file in same context
>   * test::                        Check file types and compare values
>   * true::                        Do nothing, successfully
> @@ -4944,6 +4945,70 @@ if timeout was interrupted by @key{ESC}.
>   @end deffn
>
>
> +@node smbios
> +@subsection smbios
> +
> +@deffn Command smbios @
> + [@option{--type} @var{type}] @
> + [@option{--handle} @var{handle}] @
> + [@option{--match} @var{match}] @
> + [(@option{--get-byte} | @option{--get-word} | @option{--get-dword} | @
> +   @option{--get-qword} | @option{--get-string}) @
> +   @var{offset} [@option{--set} @var{variable}]]
> +Retrieve SMBIOS information.  This command is only available on x86 and EFI
> +systems.
> +
Could we avoid exposing such details as offset in structures? It's way 
too technical perhaps something like
smbios [--handle=HANDLE|--instance=N] [--set VAR] [TABLE.VARNAME]
where table and varname will be string identifiers and would be 
translated using dictionaries. TABLE.VARNAME as whole string can be the 
key, that format is just to avoid conflicts when similar fields are 
exported in different tables. You can just put the vars you care about 
in the dictionary.
> +/*
> + * In order for any of this module to function, it needs to find an entry point
> + * structure.  This returns a pointer to a struct that identifies the fields of
> + * the EPS, or NULL if it cannot be located.
> + */
> +static const struct grub_smbios_eps *
> +grub_smbios_locate_eps (void)
> +{
> +#ifdef GRUB_MACHINE_EFI
> +  static const grub_efi_guid_t smbios_guid = GRUB_EFI_SMBIOS_TABLE_GUID;
> +  const grub_efi_system_table_t *st = grub_efi_system_table;
> +  const grub_efi_configuration_table_t *t = st->configuration_table;
> +  unsigned int i;
> +
> +  for (i = 0; i < st->num_table_entries; i++)
> +    if (grub_memcmp (&smbios_guid, &t->vendor_guid, sizeof (smbios_guid)) == 0)
> +      {
> +        grub_dprintf ("smbios", "Found entry point structure at %p\n",
> +                      t->vendor_table);
> +        return (const struct grub_smbios_eps *)t->vendor_table;
> +      }
> +    else
> +      t++;
> +#else
> +  grub_uint8_t *ptr;
> +
> +  for (ptr = (grub_uint8_t *)0x000F0000;
> +       ptr < (grub_uint8_t *)0x00100000;
> +       ptr += 16)
> +    if (grub_memcmp (ptr, "_SM_", 4) == 0
> +        && grub_byte_checksum (ptr, ptr[5]) == 0)
> +      {
> +        grub_dprintf ("smbios", "Found entry point structure at %p\n", ptr);
> +        return (const struct grub_smbios_eps *)ptr;
> +      }
> +#endif
> +
This is already present in grub-core/efiemu/*/cfgtables.c. It should 
rather be moved to separate file than duplicated.
> +/*
> + * Given a pointer to an SMBIOS structure, return the unsigned little-endian
> + * value of the requested number of bytes.  These functions avoid alignment and
> + * endianness issues.
> + */
> +static inline grub_uint8_t
> +grub_smbios_get_byte (const grub_uint8_t *structure, grub_uint8_t offset)
> +{
> +  return structure[offset];
> +}
> +
> +static inline grub_uint16_t
> +grub_smbios_get_word (const grub_uint8_t *structure, grub_uint8_t offset)
> +{
> +  return (grub_uint16_t)(grub_smbios_get_byte (structure, offset) |
> +         ((grub_uint16_t)grub_smbios_get_byte (structure, offset + 1) << 8));
> +}
> +
> +static inline grub_uint32_t
> +grub_smbios_get_dword (const grub_uint8_t *structure, grub_uint8_t offset)
> +{
> +  return (grub_uint32_t)(grub_smbios_get_word (structure, offset) |
> +         ((grub_uint32_t)grub_smbios_get_word (structure, offset + 2) << 16));
> +}
> +
> +static inline grub_uint64_t
> +grub_smbios_get_qword (const grub_uint8_t *structure, grub_uint8_t offset)
> +{
> +  return (grub_uint64_t)(grub_smbios_get_dword (structure, offset) |
> +         ((grub_uint64_t)grub_smbios_get_dword (structure, offset + 4) << 32));
> +}
> +
Why is endianness an issue? AFAIK SMBIOS is LE-only and so are all 
platforms that use it. GRUB has get_unaligned functions.
> +static grub_uint16_t
> +grub_smbios_dump_structure (const struct grub_smbios_eps *ep,
> +                            const grub_uint8_t *structure)
> +{
> +  const grub_uint8_t *ptr = structure;
> +  const grub_uint8_t *table_end = (const grub_uint8_t *)eps_table_end (ep);
> +  grub_uint8_t length = ptr[1];
> +
> +  /* Write the SMBIOS structure's mandatory four header bytes. */
> +  grub_printf ("Structure: Type=%u Length=%u Handle=%u\n",
> +               ptr[0], length, grub_smbios_get_word (ptr, 2));
> +
> +  /* Dump of the formatted area (including the header) in hex. */
> +  grub_printf (" Hex Dump: ");
> +  while (length-- > 0)
> +    grub_printf ("%02x", *ptr++);
> +  grub_printf ("\n");
> +
> +  /* Print each string found in the appended string set. */
> +  if (*ptr == 0)
> +    ptr++;
> +  while (*ptr != 0 && ptr < table_end)
> +    ptr += grub_printf (" String: %s\n", ptr) - sizeof (" String: ") + 1;
> +  ptr++;
> +
> +  /* Return the total number of bytes covered. */
> +  return ptr - structure;
> +}
> +
It's better to just dump the values GRUB knows about. Hex dump is 
probably to be avoided.
> +/* Reference: DMTF Standard DSP0134 2.7.1 Sections 6.1.2-6.1.3 */
> +
> +/*
> + * Return or print a matched SMBIOS structure.  Multiple entries can be matched
> + * if they are being printed.
> + *
> + * This method can use up to three criteria for selecting a structure:
> + *   - The "type" field                  (use -1 to ignore)
> + *   - The "handle" field                (use -1 to ignore)
> + *   - Which to return if several match  (use 0 to print all matches)
> + *
> + * The parameter "print" was added for verbose debugging.  When non-zero, the
> + * matched entries are printed to the console instead of returned.
> + */
> +static const grub_uint8_t *
> +grub_smbios_match_structure (const struct grub_smbios_eps *ep,
> +                             const grub_int16_t type,
> +                             const grub_int32_t handle,
> +                             const grub_uint16_t match,
> +                             const grub_uint8_t print)
> +{
> +  const grub_uint8_t *ptr = (const grub_uint8_t *)eps_table_begin (ep);
> +  const grub_uint8_t *table_end = (const grub_uint8_t *)eps_table_end (ep);
> +  grub_uint16_t structures = ep->intermediate.structures;
> +  grub_uint16_t structure = 0;
> +  grub_uint16_t matches = 0;
> +
> +  while (structure++ < structures && ptr < table_end)
> +    {
> +      grub_uint16_t structure_handle = grub_smbios_get_word (ptr, 2);
> +      grub_uint8_t structure_type = ptr[0];
> +
This needs to check that ptr[1] is not zero to avoid infinite loop.
> +  /* Select a single structure from the given filtering options. */
> +  structure = grub_smbios_match_structure (eps, type, handle, match, 0);
> +  if (structure == NULL)
> +    return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> +                       N_("no SMBIOS structure matched the given options"));
> +
It's not a file. Generic GRUB_ERR_IO is a better match.


