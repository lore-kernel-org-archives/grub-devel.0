Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZwZL1-0004WO-Ha
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2015 12:37:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36497)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZwZJr-0004Lo-KB
	for grub-devel@gnu.org; Wed, 11 Nov 2015 12:37:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZwZI7-0005gP-UV
	for grub-devel@gnu.org; Wed, 11 Nov 2015 12:36:27 -0500
Received: from mail-ob0-x22a.google.com ([2607:f8b0:4003:c01::22a]:35161)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZwZI7-0005gK-Q0
	for grub-devel@gnu.org; Wed, 11 Nov 2015 12:34:39 -0500
Received: by obbnk6 with SMTP id nk6so27150498obb.2
	for <grub-devel@gnu.org>; Wed, 11 Nov 2015 09:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=Tc3Oafa8TwS627fti8jr3nxtq9F4Zk5KBIIE1ybisDo=;
	b=BgKaqZYyMpbOkr+575hfibKDl2yEi+OraWeS7d7nWJhCMotOb5FqedL3hUhZD0LXWG
	KMX9IT62+dp/lyenK1aAbLMFiSSegGIqOB/aFN3CXSkjHe/85SwJOrZ463YxYC1ECShZ
	MhTv/uWanOs0FozfbYSxQy64yJxVWVg8RQrG+efZprZiqV9gsH9JehCADFi/l/QQedDp
	23dL8DPg8EOEj64FXsDBYC9/S4hiaE/gf3uvZtQpRdYEfh5yFAjKzPKW1oxBNKNuImm5
	NLoxCSnRobb7WVUW+Wv8ZPTnqG2w4V0BdYBQXXK+5CtYrOtxpu4/PWCB+piXEP6R+DlA
	SHYg==
X-Received: by 10.60.81.169 with SMTP id b9mr4426434oey.14.1447263279399; Wed,
	11 Nov 2015 09:34:39 -0800 (PST)
MIME-Version: 1.0
Received: by 10.202.55.65 with HTTP; Wed, 11 Nov 2015 09:34:19 -0800 (PST)
In-Reply-To: <56437AA3.6060102@gmail.com>
References: <1447247672-20823-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<56437AA3.6060102@gmail.com>
From: Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
Date: Wed, 11 Nov 2015 15:34:19 -0200
Message-ID: <CABaM_Xv4vq0AGYd3U0_xNKbVjy3-=crusMmoWGVDmeV80goAQA@mail.gmail.com>
Subject: Re: [PATCH v4] ofdisk: add sas disks to the device list
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22a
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
X-List-Received-Date: Wed, 11 Nov 2015 17:37:37 -0000

Yes, that could be an option. phcoder, can I commit using andrei's approach=
?
--
P. F. Smorigo


On Wed, Nov 11, 2015 at 3:28 PM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> 11.11.2015 16:14, Paulo Flabiano Smorigo =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> Same patch with the fix.
>> ---
>>   grub-core/disk/ieee1275/ofdisk.c | 75
>> ++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 75 insertions(+)
>>
>> diff --git a/grub-core/disk/ieee1275/ofdisk.c
>> b/grub-core/disk/ieee1275/ofdisk.c
>> index 297f058..ef290bc 100644
>> --- a/grub-core/disk/ieee1275/ofdisk.c
>> +++ b/grub-core/disk/ieee1275/ofdisk.c
>> @@ -260,6 +260,81 @@ dev_iterate (const struct grub_ieee1275_devalias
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
>> +      grub_uint16_t table_size;
>> +      grub_ieee1275_ihandle_t ihandle;
>> +
>> +      buf =3D grub_malloc (grub_strlen (alias->path) + 32);
>
>
> Actually I liked previous version more :) Magic hidden constants are alwa=
ys
> error prone.
>
>
>> +      if (!buf)
>> +        return;
>> +      bufptr =3D grub_stpcpy (buf, alias->path);
>> +
>> +      /* Power machines documentation specify 672 as maximum SAS disks =
in
>> +         one system. Using a slightly larger value to be safe. */
>> +      table_size =3D 768;
>> +      table =3D grub_malloc (table_size * sizeof (grub_uint64_t));
>> +
>> +      if (!table)
>> +        {
>> +          grub_free (buf);
>> +          return;
>> +        }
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
>
>
> What about
>
> grub_snprintf (bufptr, sizeof ("/disk@7766554433221100"), ... )
>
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

