Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZvpXj-0006rs-A8
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 11:43:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZvpXg-0006r4-FC
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:43:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZvpXf-0001A7-6M
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:43:40 -0500
Received: from mail-oi0-x22a.google.com ([2607:f8b0:4003:c06::22a]:34575)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZvpXf-0001A1-13
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:43:39 -0500
Received: by oies6 with SMTP id s6so59805029oie.1
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 08:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=VaUxn+DDR1qPc109NgU5Bcu1x61tw3Acm+5EkOxFKeM=;
	b=IJnv76tdRML9j0RdAAKHR2NB3Y5i5NgzMKoGJwtCq9lUK8CMahLdTfnZpwyjJ0RVq5
	rZTeSpd1np+sGBIQlwSsWiiUY4UEkMqfzsOZwoYHHq2oIlj99vHUsq+3UUn1si01DshL
	8+qy2TkW/Dz/OCZD4xqmsoO4RUYXCsC6loqVk59nBKGqYBEzBTjiS6UdC9L7CdVoVAJ5
	d5jKfxAGheL22ITSZxxVIT3p32R7PmUV/Y/HWOyskkjTqLDGDNkFeitXKo9LvtUfG9G0
	UwQi2m6DKavT/cdUHcWEh3vuwsYcHbno4CObvlzlBiEEOvXMPN33vIPUD94aa+7lfUVM
	jSwQ==
X-Received: by 10.202.220.212 with SMTP id t203mr16440167oig.73.1447087418435; 
	Mon, 09 Nov 2015 08:43:38 -0800 (PST)
MIME-Version: 1.0
Received: by 10.202.55.65 with HTTP; Mon, 9 Nov 2015 08:43:19 -0800 (PST)
In-Reply-To: <CAEaD8JPB6GRv=ByCQ_ePEnMzhE5WXYYDzkPxZ2ezmFgdx7K8jA@mail.gmail.com>
References: <1447032550-8854-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<CAEaD8JPB6GRv=ByCQ_ePEnMzhE5WXYYDzkPxZ2ezmFgdx7K8jA@mail.gmail.com>
From: Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
Date: Mon, 9 Nov 2015 14:43:19 -0200
Message-ID: <CABaM_Xtg53hRSzU-Yi0-zbzH5MKL8_dog8On9tXDMcY_nh9OOw@mail.gmail.com>
Subject: Re: [PATCH v2] ofdisk: add sas disks to the device list
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22a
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
X-List-Received-Date: Mon, 09 Nov 2015 16:43:41 -0000

On Mon, Nov 9, 2015 at 10:01 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> Le 9 nov. 2015 8:39 AM, "Paulo Flabiano Smorigo"
> <pfsmorigo@linux.vnet.ibm.com> a =C3=A9crit :
>>
>> All SAS disks attached will be added to the device list. This is the
>> second
>> version of a patch that I send a while ago [1].
>>
>> [1] https://lists.gnu.org/archive/html/grub-devel/2015-08/msg00000.html
>>
>> ---
>>  grub-core/disk/ieee1275/ofdisk.c | 76
>> ++++++++++++++++++++++++++++++++++++++++
>>  1 file changed, 76 insertions(+)
>>
>> diff --git a/grub-core/disk/ieee1275/ofdisk.c
>> b/grub-core/disk/ieee1275/ofdisk.c
>> index 297f058..afec9ba 100644
>> --- a/grub-core/disk/ieee1275/ofdisk.c
>> +++ b/grub-core/disk/ieee1275/ofdisk.c
>> @@ -260,6 +260,82 @@ dev_iterate (const struct grub_ieee1275_devalias
>> *alias)
>>        grub_free (buf);
>>        return;
>>      }
>> +  else if (grub_strcmp (alias->type, "sas_ioa") =3D=3D 0)
>> +    {
>> +      /* The method returns the number of disks and a table where
>> +       * each ID is 64-bit long. Example of sas paths:
>> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@c05db70800
>> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@a05db70800
>> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@805db70800 */
>> +
>> +      struct sas_children
>> +        {
>> +          struct grub_ieee1275_common_hdr common;
>> +          grub_ieee1275_cell_t method;
>> +          grub_ieee1275_cell_t ihandle;
>> +          grub_ieee1275_cell_t max;
>> +          grub_ieee1275_cell_t table;
>> +          grub_ieee1275_cell_t catch_result;
>> +          grub_ieee1275_cell_t nentries;
>> +        }
>> +      args;
>> +      char *buf, *bufptr, *table;
>> +      unsigned i;
>> +      grub_uint32_t table_size;
>> +      grub_ieee1275_ihandle_t ihandle;
>> +
>> +      buf =3D grub_malloc (grub_strlen (alias->path)
>> +                         + sizeof ("/disk@7766554433221100"));
>> +      if (!buf)
>> +        return;
>> +
>> +      /* 64 entries should be enough */
> Why? Sounds like an arbitrary limit. What does OF call return when it's n=
ot
> true? Does it set nentries to total or to how much it has really provided=
?

Asked the Open firmware development team...

The maximum value for max is 0xffff but this is a very high number IMHO.

About the limit, if there are more entries than will fit in the buffer
provided, you will only get up to that number. The return value is the
number in the buffer.

I tested here using max =3D 4 and nentries was 4. The table only had 4
entries as well.

>> +      table_size =3D sizeof (grub_uint64_t) * 64;
>> +      table =3D grub_malloc (table_size);
>> +
>> +      if (!table)
>> +        {
>> +          grub_free (buf);
>> +          return;
>> +        }
>> +
>> +      bufptr =3D grub_stpcpy (buf, alias->path);
>> +
>> +      if (grub_ieee1275_open (alias->path, &ihandle))
>> +        {
>> +          grub_free (buf);
>> +          grub_free (table);
>> +          return;
>> +        }
>> +
>> +      INIT_IEEE1275_COMMON (&args.common, "call-method", 4, 2);
>> +      args.method =3D (grub_ieee1275_cell_t) "get-sas-children";
>> +      args.ihandle =3D ihandle;
>> +      args.max =3D table_size;
> Please double check that this field is in bytes.

My fault. it's entries, not bytes. Will fix it.

>> +      args.table =3D (grub_ieee1275_cell_t) table;
>> +      args.catch_result =3D 0;
>> +      args.nentries =3D 0;
>> +
>> +      if (IEEE1275_CALL_ENTRY_FN (&args) =3D=3D -1)
>> +        {
>> +          grub_ieee1275_close (ihandle);
>> +          grub_free (table);
>> +          grub_free (buf);
>> +          return;
>> +        }
>> +
>> +      grub_uint64_t *ptr;
>> +      for (i =3D 0; i < args.nentries; i++)
>> +        {
>> +          ptr =3D (grub_uint64_t *) (table + sizeof (grub_uint64_t) * i=
);
>> +          grub_snprintf (bufptr, 32, "/disk@%" PRIxGRUB_UINT64_T, *ptr)=
;
> This 32 doesn't match the above allocation.

Ok.

>> +          dev_iterate_real (buf, buf);
>> +        }
>> +
>> +      grub_ieee1275_close (ihandle);
>> +      grub_free (table);
>> +      grub_free (buf);
>> +    }
>>
>>    if (!grub_ieee1275_test_flag
>> (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS)
>>        && grub_strcmp (alias->type, "block") =3D=3D 0)
>> --
>> 2.1.0
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

