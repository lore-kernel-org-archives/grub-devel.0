Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cgvp5-0005f7-RA
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2017 11:00:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32775)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1cgvp2-0005dG-73
	for grub-devel@gnu.org; Thu, 23 Feb 2017 11:00:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1cgvox-0007t6-70
	for grub-devel@gnu.org; Thu, 23 Feb 2017 11:00:48 -0500
Received: from nm27-vm6.bullet.mail.gq1.yahoo.com ([98.136.216.149]:41960)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1cgvow-0007sa-S4
	for grub-devel@gnu.org; Thu, 23 Feb 2017 11:00:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ymail.com; s=s2048;
	t=1487865640; bh=HE+xBxi4/LTliBuPK3mhW3mCWK44PezvLE0uRDRLr+w=;
	h=Date:From:Reply-To:To:Subject:References:From:Subject;
	b=QeTmbze6o9j5qWR2hIu2WwSrLDGlGjbEhPAlGS4fHRajV/ZmPw96chHu1sffQemmUtQLxSpwSDq0QubZS91bSwUtfR8HhKHhhxCI1FvqpfiTVJwaaw+Fs2kzecdCwbOQmWuFqcQkBpCymjPAiskiVkP4ksu5uW0cuc62Mc2pxPn67qsiaGPJhHSDMjxG1Lsca/NlxsDfkLcpOrmkOxErwBsq96NlLfah5tlHrWO9hPw+8p1mMU1qDO3qrTqiAENYRaECuSfTnsDU8pj7B8yjS1Fd3mMmYZ30WRJgJbPpAmjHamqsVF7Kvm4GArGqZQ6cCqtfRx2li0iOJSJRhwj3lA==
Received: from [98.137.12.190] by nm27.bullet.mail.gq1.yahoo.com with NNFMP;
	23 Feb 2017 16:00:40 -0000
Received: from [98.137.12.193] by tm11.bullet.mail.gq1.yahoo.com with NNFMP;
	23 Feb 2017 16:00:40 -0000
Received: from [127.0.0.1] by omp1001.mail.gq1.yahoo.com with NNFMP;
	23 Feb 2017 16:00:40 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 628139.14128.bm@omp1001.mail.gq1.yahoo.com
X-YMail-OSG: lUzOr8MVM1nJKN624JyWE98JJ0DaTyVDFU8sN9neNSJMLruK9Fk8lVGhK_DQNV_
	PbvGmY3xs7bUSixUALVm4GZLG9xxipanhQRHQGAdtBv8aiPMZ_zhzEYnqgxUQitHHxSfkuoN59vq
	JGZaL0NT2v0GJdabzPz4VUm0CxMZjPSrTwrBmHQk99B296TEV27S0KUN84Kkr3nsZZXNl2VEQWaF
	UrKHL7rkxuaaoFH2iF6xDOx9rBizzXCJb1zZ.G.wd.DpXt8WiA6cGKK_1Ic2b_fS2kNG0oCCQNW1
	Touu_3LqzNVclrixyxQORjBEqfBA12f0MdyhFI4IaixO3yt.svgo1NbP7qWLMfx..YVmFq5k.bGx
	EVL3eMQoQn.s33qblVOAGByo4og1zUMPAy3cCPfDwAdSy.82P_UAaI43M.QylAAjDW8DyhLC.utC
	z7TWp3r31VRTO6BENhSWzE_bYrbtdxX_R1WL1g.Q6C0FVyriym.ITVrzqFaNVsjRpVvAqE3jbxR6
	XyQUBLpPpQLtPKqUfakSYIGp.QrI1RZ7MZvRCNecKRmzZNU4-
Received: from jws300008.mail.gq1.yahoo.com by
	sendmailws110.mail.gq1.yahoo.com;
	Thu, 23 Feb 2017 16:00:40 +0000; 1487865640.196
Date: Thu, 23 Feb 2017 16:00:39 +0000 (UTC)
From: Nando Eva <nando4eva@ymail.com>
Reply-To: Nando Eva <nando4eva@ymail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Message-ID: <1736729449.4676062.1487865639993@mail.yahoo.com>
Subject: Loading DSDT table using 'acpi' or some memory write command?
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_4676061_783947095.1487865639991"
References: <1736729449.4676062.1487865639993.ref@mail.yahoo.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 98.136.216.149
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Feb 2017 16:00:50 -0000

------=_Part_4676061_783947095.1487865639991
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi grub-devel,
I'm endeavouring to pre-load a modified DSDT table using grub2. The syntax I've tried being as shown below, after which I chainload to Win10. This being done on a Dell E6540 with Win10 and grub 2.02 (or older.. tried many versions, same result).

acpi /efi/dsdt.amlacpi --load-table dsdt /efi/dsdt.amlchainloader /efi/Boot/bootx64.efi
Then I do 'acpidump -b' to peruse the DSDT table. In all cases, it remains the same system BIOS one, not my modified /efi/dsdt.aml one.

I've also set 'set debug=all' and can see grub2 is reading my modified dsdt file and doing memory writes.
So two questions:
1. Is 'acpi' not capable of loading a DSDT table for use with Win10?
2. if that is the case, is there some 'memload' or 'writefromfile' type command where I give a memory address and a file which grub2 can then write? The idea is simply to replace the existing DSDT at it's address with one given by the file of same size or smaller.
Thank you,Nando




------=_Part_4676061_783947095.1487865639991
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div style=3D"color:#000; background-color:#fff; f=
ont-family:verdana, helvetica, sans-serif;font-size:13px"><div id=3D"yui_3_=
16_0_ym19_1_1487865048843_14530">Hi grub-devel,</div><div id=3D"yui_3_16_0_=
ym19_1_1487865048843_14531"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_ym1=
9_1_1487865048843_14532">I'm endeavouring to pre-load a modified DSDT table=
 using grub2. The syntax I've tried being as shown below, after which I cha=
inload to Win10. This being done on a Dell E6540 with Win10 and grub 2.02 (=
or older.. tried many versions, same result).<br></div><div dir=3D"ltr" id=
=3D"yui_3_16_0_ym19_1_1487865048843_14533"><br></div><div dir=3D"ltr" id=3D=
"yui_3_16_0_ym19_1_1487865048843_14534">acpi /efi/dsdt.aml</div><div dir=3D=
"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14535">acpi --load-table dsdt /=
efi/dsdt.aml</div><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14=
537">chainloader /efi/Boot/bootx64.efi</div><div dir=3D"ltr" id=3D"yui_3_16=
_0_ym19_1_1487865048843_14538"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_=
ym19_1_1487865048843_14539">Then I do 'acpidump -b' to peruse the DSDT tabl=
e. In all cases, it=20
remains the same system BIOS one, not my modified /efi/dsdt.aml one.<br></d=
iv><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14540"><br></div>=
<div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14541">I've also set=
 'set debug=3Dall' and can see grub2 is reading my modified dsdt file and d=
oing memory writes.</div><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_148786504=
8843_14543"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_148786504884=
3_14562">So two questions:</div><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_14=
87865048843_14561"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_14878=
65048843_14544">1. Is 'acpi' not capable of loading a DSDT table for use wi=
th Win10?</div><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14545=
"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14546">2=
. if that is the case, is there some 'memload' or 'writefromfile' type comm=
and where I give a memory address and a file which grub2 can then write? Th=
e idea is simply to replace the existing DSDT at it's address with one give=
n by the file of same size or smaller.</div><div dir=3D"ltr" id=3D"yui_3_16=
_0_ym19_1_1487865048843_14547"><br></div><div dir=3D"ltr">Thank you,</div><=
div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14560">Nando<br></div=
><div dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14551"><br></div><d=
iv dir=3D"ltr" id=3D"yui_3_16_0_ym19_1_1487865048843_14552"><br></div><div>=
<br></div></div></body></html>
------=_Part_4676061_783947095.1487865639991--

