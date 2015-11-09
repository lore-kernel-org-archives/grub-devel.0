Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zvkx4-0005Gh-HZ
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 06:49:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55010)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zvkx1-0005F9-2C
	for grub-devel@gnu.org; Mon, 09 Nov 2015 06:49:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zvkwz-00054j-Q9
	for grub-devel@gnu.org; Mon, 09 Nov 2015 06:49:30 -0500
Received: from mail-ob0-x22b.google.com ([2607:f8b0:4003:c01::22b]:34587)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zvkwz-00054W-Kc
	for grub-devel@gnu.org; Mon, 09 Nov 2015 06:49:29 -0500
Received: by obbza9 with SMTP id za9so138193003obb.1
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 03:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	bh=q51Q4/jMNBpL2EUADL098Z3smDFiN2ZpdilWXNFXFIo=;
	b=uPazMYtmQ6PkP0RYjRjbvDKdnbFJ32u5XubEzYpfC+Vbc16Kf23uHduGtKe436fRpx
	ycUb9ONqWX5EBFsrv7wcPzISb0NVrCt1omHRENLDDaD1tBEwloJ6RwPU+IMw6Qj236rD
	aJeUadNzabVGE6zvh/4s+/RE/WXbpjgQ3NlL2t1SO6DSKHnmCj7JxAckJiLQ741EKaS6
	lNNl/++kM2/EouDaYuPLUskHcflPd56q5lNPBcVIY/Ar/WRdej2nV3T7MfWP4aq6iggn
	MCJLiN03OrNPHcbajOVMesr8PZdjQdTUNA+aePJ9tKtmbAugkh8sjNQaeLE8peuE6/KT
	Hmjg==
X-Received: by 10.182.29.72 with SMTP id i8mr15699817obh.67.1447069768850;
	Mon, 09 Nov 2015 03:49:28 -0800 (PST)
MIME-Version: 1.0
Received: by 10.202.55.65 with HTTP; Mon, 9 Nov 2015 03:49:09 -0800 (PST)
In-Reply-To: <56401EA9.1070203@gmail.com>
References: <1447032550-8854-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<56401EA9.1070203@gmail.com>
From: Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
Date: Mon, 9 Nov 2015 09:49:09 -0200
Message-ID: <CABaM_XsVCT5Hw1AXFkf6EZEzcMkbSDw27Np-1rKkNHCp566AOQ@mail.gmail.com>
Subject: Re: [PATCH v2] ofdisk: add sas disks to the device list
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22b
Cc: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Mon, 09 Nov 2015 11:49:32 -0000

On Mon, Nov 9, 2015 at 2:18 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrot=
e:
> 09.11.2015 04:29, Paulo Flabiano Smorigo =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>> All SAS disks attached will be added to the device list. This is the
>> second
>> version of a patch that I send a while ago [1].
>>
>> [1] https://lists.gnu.org/archive/html/grub-devel/2015-08/msg00000.html
>>
>> ---
>>   grub-core/disk/ieee1275/ofdisk.c | 76
>> ++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 76 insertions(+)
>>
>> diff --git a/grub-core/disk/ieee1275/ofdisk.c
>> b/grub-core/disk/ieee1275/ofdisk.c
>> index 297f058..afec9ba 100644
>> --- a/grub-core/disk/ieee1275/ofdisk.c
>> +++ b/grub-core/disk/ieee1275/ofdisk.c
>> @@ -260,6 +260,82 @@ dev_iterate (const struct grub_ieee1275_devalias
>> *alias)
>>         grub_free (buf);
>>         return;
>>       }
>> +  else if (grub_strcmp (alias->type, "sas_ioa") =3D=3D 0)
>> +    {
>> +      /* The method returns the number of disks and a table where
>> +       * each ID is 64-bit long. Example of sas paths:
>> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@c05db70800
>> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@a05db70800
>> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@805db70800 */
>
>
> Did you omit last 3 bytes on purpose?
>
> Out of curiosity - is it really true that SAS address is written backward=
s
> (at least, I assume this is SAS address)?

The 3 missing bytes are leading zeros that it's not used in the path.

This is the table that I got:

000000 00 00 00 c0 5d b7 08 00 00 00 00 a0 5d b7 08 00
000010 00 00 00 80 5d b7 08 00 00 00 00 60 5d b7 08 00
000020 00 00 00 40 5d b7 08 00 00 00 00 20 5d b7 08 00
000030 50 05 07 60 64 79 f9 01 00 00 00 00 00 00 00 00
000040 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
000050 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
...

It's not backwards, each address has a space between them. It's exactly 128=
GB:

>>> (0xc05db70800-0xa05db70800)/(1024.**3)
128.0

>
>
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
>> +          dev_iterate_real (buf, buf);
>> +        }
>> +
>> +      grub_ieee1275_close (ihandle);
>> +      grub_free (table);
>> +      grub_free (buf);
>> +    }
>>
>>     if (!grub_ieee1275_test_flag
>> (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS)
>>         && grub_strcmp (alias->type, "block") =3D=3D 0)
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

