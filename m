Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOaRU-0004cq-Tm
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 16:10:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOaRR-0004bi-Ml
	for grub-devel@gnu.org; Sun, 29 Apr 2012 16:09:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOaRP-0006wq-6z
	for grub-devel@gnu.org; Sun, 29 Apr 2012 16:09:57 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:39337)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOaRP-0006wD-0D
	for grub-devel@gnu.org; Sun, 29 Apr 2012 16:09:55 -0400
Received: by qady23 with SMTP id y23so1358981qad.14
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 13:09:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=2uxWJvZI/LUlkb7XZmBDdAYFSqhtSIjK3MX4Q2YMnQc=;
	b=qMFOUXHZr4WMkRbZOGqdma8tMHwQbGyqm9u1A+8nwN9H4JADiJ25IHW6cBcEmvnRXW
	om6dpCHL/evLt5OzTswoHCdowKQpGBjVYG31zdqkX6nRGQ9iE5s30l8q2BA/2Suou7zB
	xaH9BiqPc+sCYA/9XAWyapRrZtx6Kp42xc0NoWSSY+BJMSM6cSkzXW41VWE9Jkn82g+V
	BNNcUjQFUMfYrkU9P0nBPbvkKKVaVAn791QK9/tOvE/71d3IJJ2csWZ3PxRiAHxDUUYl
	bCjUVB2XrLWM9Gv5C/oxrvvO3Swb+IgFrZS4Syyo6/rIHGjXsclCb/GdrsSbUaDkc2s/
	Z/Tw==
MIME-Version: 1.0
Received: by 10.229.87.7 with SMTP id u7mr4696821qcl.15.1335730193298; Sun, 29
	Apr 2012 13:09:53 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sun, 29 Apr 2012 13:09:53 -0700 (PDT)
In-Reply-To: <4F9D5FE6.9040909@gmail.com>
References: <CAF-6-Q2+tkzMPMaLfnc1ATQ9MPWDCi4+e49qTungLPU898B34w@mail.gmail.com>
	<4F9D5FE6.9040909@gmail.com>
Date: Mon, 30 Apr 2012 04:09:53 +0800
Message-ID: <CAF-6-Q1NssDnY-RrSoXCVt=QoYRB2v=8RSc1g-iC=ZACUY4viQ@mail.gmail.com>
Subject: Re: [PATCH] New command testspeed
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016364eca18aff38d04bed6eb89
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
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
X-List-Received-Date: Sun, 29 Apr 2012 20:10:00 -0000

--0016364eca18aff38d04bed6eb89
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

Pls check out this one.

2012/4/29 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 29.04.2012 17:12, Bean wrote:
>> Hi,
>>
>> This patch add a new command testspeed which read a file and then
>> print the speed. It's quite useful in debugging the efficiency of fs
>> or network drivers.
>>
>> -- Best wishes Bean
>>
>> testspeed.txt
>>
>>
>> =3D=3D=3D modified file 'grub-core/Makefile.core.def'
>> --- grub-core/Makefile.core.def =C2=A0 =C2=A0 =C2=A0 2012-04-01 19:35:18=
 +0000
>> +++ grub-core/Makefile.core.def =C2=A0 =C2=A0 =C2=A0 2012-04-29 12:10:27=
 +0000
>> @@ -1840,3 +1840,7 @@
>> =C2=A0 =C2=A0enable =3D i386;
>> =C2=A0};
>>
>> +module =3D {
>> + =C2=A0name =3D testspeed;
>> + =C2=A0common =3D commands/testspeed.c;
>> +};
>>
>> =3D=3D=3D added file 'grub-core/commands/testspeed.c'
>> --- grub-core/commands/testspeed.c =C2=A0 =C2=A01970-01-01 00:00:00 +000=
0
>> +++ grub-core/commands/testspeed.c =C2=A0 =C2=A02012-04-29 15:10:24 +000=
0
>> @@ -0,0 +1,114 @@
>> +/* testspeed.c - Command to test file read speed =C2=A0*/
>> +/*
>> + * =C2=A0GRUB =C2=A0-- =C2=A0GRand Unified Bootloader
>> + * =C2=A0Copyright (C) 2011 =C2=A0Free Software Foundation, Inc.
> We're in 2012, not 2011.
>> + *
>> +
>> +static const struct grub_arg_option options[] =3D
>> + =C2=A0{
>> + =C2=A0 =C2=A0{"size", 's', 0, N_("Specify block size."), 0, ARG_TYPE_I=
NT},
> The name of the option is confusing. Someone may think it's about
> limiting total size.
>> + =C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}
>> + =C2=A0};
>> +
>> +static grub_err_t
>> +grub_cmd_testspeed (grub_extcmd_context_t ctxt, int argc, char **args)
>> +{
>> + =C2=A0struct grub_arg_list *state =3D ctxt->state;
>> + =C2=A0grub_uint32_t start;
>> + =C2=A0grub_uint32_t end;
>> + =C2=A0grub_size_t block_size;
>> + =C2=A0grub_disk_addr_t total_size;
>> + =C2=A0char *buffer;
>> + =C2=A0grub_file_t file;
>> +
>> + =C2=A0if (argc =3D=3D 0)
>> + =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("no filename=
 is specified"));
> Please avoid adding strings for translation meaning exactly the same as
> an already present string but using another form.
> In this case it should have been "filename expected"
>> +
>> + =C2=A0block_size =3D (state[0].set) ?
>> + =C2=A0 =C2=A0grub_strtoul (state[0].arg, 0, 0) : DEFAULT_BLOCK_SIZE;
> You forget to check the validity of block_size. (in particular 0 is
> invalid, overflowing numbers probably as well)
>> +
>> + =C2=A0buffer =3D grub_malloc (block_size);
>> + =C2=A0if (buffer =3D=3D NULL)
>> + =C2=A0 =C2=A0return grub_errno;
>> +
>> + =C2=A0file =3D grub_file_open (args[0]);
>> + =C2=A0if (file =3D=3D NULL)
>> + =C2=A0 =C2=A0goto quit;
>> +
>> + =C2=A0total_size =3D 0;
>> + =C2=A0start =3D grub_get_time_ms ();
>> + =C2=A0while (1)
>> + =C2=A0 =C2=A0{
>> + =C2=A0 =C2=A0 =C2=A0grub_ssize_t size =3D grub_file_read (file, buffer=
, block_size);
>> + =C2=A0 =C2=A0 =C2=A0if (size <=3D 0)
>> + =C2=A0 =C2=A0 break;
>> + =C2=A0 =C2=A0 =C2=A0total_size +=3D size;
>> + =C2=A0 =C2=A0}
>> + =C2=A0end =3D grub_get_time_ms ();
>> + =C2=A0grub_file_close (file);
>> +
>> + =C2=A0grub_printf_ (N_("File size: %llu bytes \n"), (unsigned long lon=
g) total_size);
>> + =C2=A0grub_printf_ (N_("Elapsed time: %d.%03d seconds \n"), (end - sta=
rt) / 1000,
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (end - start) % 1000);
> Even in English these sentences are numerically incorrect. E.g
> "File size: 1 bytes"
> In other languages it gets worse since the form may depend on trailing
> digit. Please use units abbreviations as they are invariant.
>> +
>> + =C2=A0if (end !=3D start)
>> + =C2=A0 =C2=A0{
>> + =C2=A0 =C2=A0 =C2=A0grub_uint64_t q, r;
>> + =C2=A0 =C2=A0 =C2=A0const char *suffix =3D " KMG";
>> +
>> + =C2=A0 =C2=A0 =C2=A0q =3D grub_divmod64(total_size * 1000000, end - st=
art, NULL);
>> + =C2=A0 =C2=A0 =C2=A0while (q > 1024000 && suffix[1] !=3D 0)
> It should be >=3D
>> + =C2=A0 =C2=A0 {
>> + =C2=A0 =C2=A0 =C2=A0 q >>=3D 10;
>> + =C2=A0 =C2=A0 =C2=A0 suffix++;
>> + =C2=A0 =C2=A0 }
>> +
>> + =C2=A0 =C2=A0 =C2=A0q =3D grub_divmod64(q, 1000, &r);
> This whole algorithm uses too much divisions. Moreover a better
> algorithm is already available in ls.c. Please avoid duplicating code
> and use already present algorithm.
>> + =C2=A0 =C2=A0 =C2=A0grub_printf_ (N_("Speed: %llu.%03d %cB/s \n"),
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned long=
 long) q, (int) r, suffix[0]);
> It's wrong since you work with binary prefixes and so it should be KiB
> and not KB. Also suffixes need to be translatable as well. E.g. in
> Russian one would use "=D0=93=D0=B8=D0=91" and not "Gi=D0=91".
> While old code isn't properly localisable yet (i.a. hdparm code is a
> mess) and it's part of ongoing effort, all new code has to be fully
> localisable, other than the limitations documented in manual or
> developer manual.
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Best wishes
Bean

--0016364eca18aff38d04bed6eb89
Content-Type: text/plain; charset=US-ASCII; name="testspeed.txt"
Content-Disposition: attachment; filename="testspeed.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_h1mj949r1

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZicKLS0tIGdydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZgkyMDEyLTA0LTAxIDE5OjM1OjE4ICswMDAwCisrKyBncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5kZWYJMjAxMi0wNC0yOSAxMjoxMDoyNyArMDAwMApAQCAtMTg0
MCwzICsxODQwLDcgQEAKICAgZW5hYmxlID0gaTM4NjsKIH07CiAKK21vZHVsZSA9IHsKKyAgbmFt
ZSA9IHRlc3RzcGVlZDsKKyAgY29tbW9uID0gY29tbWFuZHMvdGVzdHNwZWVkLmM7Cit9OwoKPT09
IGFkZGVkIGZpbGUgJ2dydWItY29yZS9jb21tYW5kcy90ZXN0c3BlZWQuYycKLS0tIGdydWItY29y
ZS9jb21tYW5kcy90ZXN0c3BlZWQuYwkxOTcwLTAxLTAxIDAwOjAwOjAwICswMDAwCisrKyBncnVi
LWNvcmUvY29tbWFuZHMvdGVzdHNwZWVkLmMJMjAxMi0wNC0yOSAyMDowNDowNSArMDAwMApAQCAt
MCwwICsxLDEyOSBAQAorLyogdGVzdHNwZWVkLmMgLSBDb21tYW5kIHRvIHRlc3QgZmlsZSByZWFk
IHNwZWVkICAqLworLyoKKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCisg
KiAgQ29weXJpZ2h0IChDKSAyMDEyICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
CisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3VyIG9w
dGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4g
dGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FS
UkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5U
QUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAq
ICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZ
b3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3Lmdu
dS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi9tbS5oPgorI2luY2x1ZGUg
PGdydWIvZmlsZS5oPgorI2luY2x1ZGUgPGdydWIvdGltZS5oPgorI2luY2x1ZGUgPGdydWIvbWlz
Yy5oPgorI2luY2x1ZGUgPGdydWIvZGwuaD4KKyNpbmNsdWRlIDxncnViL2V4dGNtZC5oPgorI2lu
Y2x1ZGUgPGdydWIvaTE4bi5oPgorCitHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7CisKKyNk
ZWZpbmUgREVGQVVMVF9CTE9DS19TSVpFCTY1NTM2CisKK3N0YXRpYyBjb25zdCBzdHJ1Y3QgZ3J1
Yl9hcmdfb3B0aW9uIG9wdGlvbnNbXSA9CisgIHsKKyAgICB7InNpemUiLCAncycsIDAsIE5fKCJT
cGVjaWZ5IHNpemUgZm9yIGVhY2ggcmVhZCBvcGVyYXRpb24iKSwgMCwgQVJHX1RZUEVfSU5UfSwK
KyAgICB7MCwgMCwgMCwgMCwgMCwgMH0KKyAgfTsKKworc3RhdGljIGNvbnN0IGNoYXIqIGdydWJf
aHVtYW5fc2l6ZXNbXSA9CisgIHtOXygiQiIpLCBOXygiS2lCIiksIE5fKCJNaUIiKSwgTl8oIkdp
QiIpLCBOXygiVGlCIil9OworCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9jbWRfdGVzdHNwZWVk
IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdzKQorewor
ICBzdHJ1Y3QgZ3J1Yl9hcmdfbGlzdCAqc3RhdGUgPSBjdHh0LT5zdGF0ZTsKKyAgZ3J1Yl91aW50
MzJfdCBzdGFydDsKKyAgZ3J1Yl91aW50MzJfdCBlbmQ7CisgIGdydWJfc3NpemVfdCBibG9ja19z
aXplOworICBncnViX2Rpc2tfYWRkcl90IHRvdGFsX3NpemU7CisgIGNoYXIgKmJ1ZmZlcjsKKyAg
Z3J1Yl9maWxlX3QgZmlsZTsKKworICBpZiAoYXJnYyA9PSAwKQorICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJmaWxlbmFtZSBleHBlY3RlZCIpKTsKKwor
ICBibG9ja19zaXplID0gKHN0YXRlWzBdLnNldCkgPworICAgIGdydWJfc3RydG91bCAoc3RhdGVb
MF0uYXJnLCAwLCAwKSA6IERFRkFVTFRfQkxPQ0tfU0laRTsKKworICBpZiAoYmxvY2tfc2l6ZSA8
PSAwKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJp
bnZhbGlkIGJsb2NrIHNpemUiKSk7CisKKyAgYnVmZmVyID0gZ3J1Yl9tYWxsb2MgKGJsb2NrX3Np
emUpOworICBpZiAoYnVmZmVyID09IE5VTEwpCisgICAgcmV0dXJuIGdydWJfZXJybm87CisKKyAg
ZmlsZSA9IGdydWJfZmlsZV9vcGVuIChhcmdzWzBdKTsKKyAgaWYgKGZpbGUgPT0gTlVMTCkKKyAg
ICBnb3RvIHF1aXQ7CisKKyAgdG90YWxfc2l6ZSA9IDA7CisgIHN0YXJ0ID0gZ3J1Yl9nZXRfdGlt
ZV9tcyAoKTsKKyAgd2hpbGUgKDEpCisgICAgeworICAgICAgZ3J1Yl9zc2l6ZV90IHNpemUgPSBn
cnViX2ZpbGVfcmVhZCAoZmlsZSwgYnVmZmVyLCBibG9ja19zaXplKTsKKyAgICAgIGlmIChzaXpl
IDw9IDApCisJYnJlYWs7CisgICAgICB0b3RhbF9zaXplICs9IHNpemU7CisgICAgfQorICBlbmQg
PSBncnViX2dldF90aW1lX21zICgpOworICBncnViX2ZpbGVfY2xvc2UgKGZpbGUpOworCisgIGdy
dWJfcHJpbnRmXyAoTl8oIkZpbGUgc2l6ZTogJWxsdSBCIFxuIiksICh1bnNpZ25lZCBsb25nIGxv
bmcpIHRvdGFsX3NpemUpOworICBncnViX3ByaW50Zl8gKE5fKCJFbGFwc2VkIHRpbWU6ICVkLiUw
M2QgcyBcbiIpLCAoZW5kIC0gc3RhcnQpIC8gMTAwMCwKKwkJKGVuZCAtIHN0YXJ0KSAlIDEwMDAp
OworCisgIGlmIChlbmQgIT0gc3RhcnQpCisgICAgeworICAgICAgZ3J1Yl91aW50NjRfdCBmcmFj
dGlvbjsKKyAgICAgIGdydWJfdWludDY0X3Qgd2hvbGUgPQorCWdydWJfZGl2bW9kNjQgKHRvdGFs
X3NpemUgKiAxMDAwVUxMLCBlbmQgLSBzdGFydCwgJmZyYWN0aW9uKTsKKyAgICAgIGdydWJfdWlu
dDY0X3Qgc3BlZWQgPSB3aG9sZSAqIDEwMDBVTEw7CisgICAgICBpbnQgc3AgPSB3aG9sZTsKKyAg
ICAgIGludCB1bml0cyA9IDA7CisKKyAgICAgIHdoaWxlIChzcCAvIDEwMjQpCisJeworCSAgc3Bl
ZWQgPSAoc3BlZWQgKyA1MTIpIC8gMTAyNDsKKwkgIHNwIC89IDEwMjQ7CisJICB1bml0cysrOwor
CX0KKworICAgICAgaWYgKHVuaXRzKQorCXdob2xlID0gZ3J1Yl9kaXZtb2Q2NCAoc3BlZWQsIDEw
MDAsICZmcmFjdGlvbik7CisgICAgICBlbHNlCisJZnJhY3Rpb24gPSBncnViX2Rpdm1vZDY0IChm
cmFjdGlvbiAqIDEwMDBVTEwsIGVuZCAtIHN0YXJ0LCBOVUxMKTsKKworICAgICAgZ3J1Yl9wcmlu
dGZfIChOXygiU3BlZWQ6ICVsbHUuJTAzZCAlcy9zIFxuIiksCisJCSAgICAodW5zaWduZWQgbG9u
ZyBsb25nKSB3aG9sZSwgKGludCkgZnJhY3Rpb24sCisJCSAgICBncnViX2h1bWFuX3NpemVzW3Vu
aXRzXSk7CisgICAgfQorCisgcXVpdDoKKyAgZ3J1Yl9mcmVlIChidWZmZXIpOworCisgIHJldHVy
biBncnViX2Vycm5vOworfQorCitzdGF0aWMgZ3J1Yl9leHRjbWRfdCBjbWQ7CisMCitHUlVCX01P
RF9JTklUKHRpbWUpCit7CisgIGNtZCA9IGdydWJfcmVnaXN0ZXJfZXh0Y21kICgidGVzdHNwZWVk
IiwgZ3J1Yl9jbWRfdGVzdHNwZWVkLCAwLCBOXygiWy1zIFNJWkVdIEZJTEVOQU1FIiksCisJCQkg
ICAgICBOXygiVGVzdCBmaWxlIHJlYWQgc3BlZWQuIiksCisJCQkgICAgICBvcHRpb25zKTsKK30K
KworR1JVQl9NT0RfRklOSSh0aW1lKQoreworICBncnViX3VucmVnaXN0ZXJfZXh0Y21kIChjbWQp
OworfQoK
--0016364eca18aff38d04bed6eb89--

