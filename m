Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAjKr-0004La-2z
	for mharc-grub-devel@gnu.org; Sun, 31 May 2009 07:36:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAjKp-0004LA-8V
	for grub-devel@gnu.org; Sun, 31 May 2009 07:36:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAjKk-0004KE-24
	for grub-devel@gnu.org; Sun, 31 May 2009 07:36:14 -0400
Received: from [199.232.76.173] (port=56922 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAjKj-0004KB-RW
	for grub-devel@gnu.org; Sun, 31 May 2009 07:36:09 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:42528)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAjKj-0000dL-5Z
	for grub-devel@gnu.org; Sun, 31 May 2009 07:36:09 -0400
Received: by fxm17 with SMTP id 17so7787695fxm.42
	for <grub-devel@gnu.org>; Sun, 31 May 2009 04:36:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=yeLZnrWKvNy2uvpy/F2JIm0lZKjvA3C4exsCHN1WPV8=;
	b=iWi2QeQLQJs9KPYs4wSYEMLEoc1M3XGeFqVl7IEGNjU+MWFiwvyvU7FzTayFzzyASZ
	P4gWPTkXKhNY7QI3eq2KY50BD2fLydhthaxeFm3/+5EaAWdjJ3YK7KMpHFcRgDxzjf2F
	EEcSBwTGHLTIEEinXcj+H7TcFelpUIbOryFSk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=HPKPGSEW7+tllGGNCvXaadf3qHfQThiDVRIgiYxbwwCk+Scf2U6IVi87cK8/a7nQ7h
	aVsRAIcfxBqoExq1ecuix4jl0MGFTCJoNyByt7JZwFyURwlBIb1NSDflPct/feWFC4Cj
	4EwLDEwVrG9xkvHa6W37i56roJAsZbpHQXBVM=
MIME-Version: 1.0
Received: by 10.204.50.195 with SMTP id a3mr4483472bkg.123.1243769767867; Sun, 
	31 May 2009 04:36:07 -0700 (PDT)
In-Reply-To: <1243764078.22342.10.camel@accesodirecto.casa>
References: <49E3E0FB.1070907@verizon.net>
	<d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
	<1241883761.22837.97.camel@accesodirecto.casa>
	<1242265918.21129.27.camel@mj>
	<d7ead6de0905132349g3fcee9e1ja0e432e6a7be5252@mail.gmail.com>
	<1242309828.12546.15.camel@mj>
	<d7ead6de0905140801k6e2b1715yd7c3b6a3cfa93217@mail.gmail.com>
	<1242325022.6056.7.camel@mj>
	<d7ead6de0905300828i4d7bdff7m132d6213a0c89eca@mail.gmail.com>
	<1243764078.22342.10.camel@accesodirecto.casa>
Date: Sun, 31 May 2009 13:36:07 +0200
Message-ID: <d7ead6de0905310436r5fbfb55duabdf1751bbeb5b1a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5ad0d3235fd046b33b701
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 31 May 2009 11:36:15 -0000

--001636c5ad0d3235fd046b33b701
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

2009/5/31 Javier Mart=EDn <lordhabbit@gmail.com>:
> El s=E1b, 30-05-2009 a las 17:28 +0200, Vladimir 'phcoder' Serbinenko
> escribi=F3:
>> >> > I'm fine with the change from "const void" to "const char", but we =
need
>> >> > to remove a preceding comment about void labels.
>> >> It's not that I'm opposed to void in principle. Just using the same
>> >> constructions to do the same things in different files makes code
>> >> easier to learn and port
>> >
>> > I wonder if we can go the other way and use void for all labels withou=
t
>> > storage. =A0Indeed, it's too easy to misuse a char variable by forgett=
ing
>> > the ampersand before it.
>> Not =A0char []
> What if someone sees the code and thinks it's truly a char array? I
> insist: you are stirring a tempest in a teapot.
You're right. It turns into discussion about apple and oranges. Let's
forget this part
> Put it that way, I agree with your change. To the scrapper with
> parse_biosdisk then!
Sorry, I didn't mean to upset you. Here is a patch to do it
> I think the new behaviour
It's not a new behaviour on valid inputs since biosdisk does exactly
the same transformation.
> should be mentioned in
> the drivemap --help command, though I'm too tangled up with finals to be
> of any utility right now.
Good luck with your exams

Doing some tests I discovered that freedos MBR (but not the
bootsector) relies on %dl being preserved across int 0x13. In the
patch you can see additional hassle to preserve %dx.
Another problem I discovered is that %dl (chainloader) and bootdrive
(multiboot) passed to payload is out of sync.
Does anyone has a suggestion how to do it cleanly. The problems are:
-chainloader/multiboot shouldn't depend on biosdisk if possible
-%dl should be set accordingly to mapping
-%dl should be correct even if grub2 uses its own drivers (now it's
set to nonsense)
I have some ideas on this subject but would like to hear what others think.

--=20
Regards
Vladimir 'phcoder' Serbinenko

--001636c5ad0d3235fd046b33b701
Content-Type: text/x-patch; charset=US-ASCII; name="biosdisk.diff"
Content-Disposition: attachment; filename="biosdisk.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvdoe5m91

ZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2kzODYvcGMvZHJpdmVtYXAuYyBiL2NvbW1hbmRzL2kzODYv
cGMvZHJpdmVtYXAuYwppbmRleCA5OGY0Mzc4Li44OThmYjUxIDEwMDY0NAotLS0gYS9jb21tYW5k
cy9pMzg2L3BjL2RyaXZlbWFwLmMKKysrIGIvY29tbWFuZHMvaTM4Ni9wYy9kcml2ZW1hcC5jCkBA
IC0xNDMsNjIgKzE0Myw2IEBAIGRyaXZlbWFwX3JlbW92ZSAoZ3J1Yl91aW50OF90IG5ld2RyaXZl
KQogICAgIH0KIH0KIAotLyogR2l2ZW4gYSBkZXZpY2UgbmFtZSwgcmVzb2x2ZXMgaXRzIEJJT1Mg
ZGlzayBudW1iZXIgYW5kIHN0b3JlcyBpdCBpbiB0aGUKLSAgIHBhc3NlZCBsb2NhdGlvbiwgd2hp
Y2ggc2hvdWxkIG9ubHkgYmUgdHJ1c3RlZCBpZiBFUlJfTk9ORSBpcyByZXR1cm5lZC4gICovCi1z
dGF0aWMgZ3J1Yl9lcnJfdAotcGFyc2VfYmlvc2Rpc2sgKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJf
dWludDhfdCAqZGlza251bSkKLXsKLSAgZ3J1Yl9kaXNrX3QgZGlzazsKLSAgLyogU2tpcCB0aGUg
Zmlyc3QgKCBpbiAoaGQwKSAtIGRpc2tfb3BlbiB3YW50cyBqdXN0IHRoZSBuYW1lLiAgKi8KLSAg
aWYgKCpuYW1lID09ICcoJykKLSAgICBuYW1lKys7Ci0KLSAgZGlzayA9IGdydWJfZGlza19vcGVu
IChuYW1lKTsKLSAgaWYgKCEgZGlzaykKLSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
VU5LTk9XTl9ERVZJQ0UsICJ1bmtub3duIGRldmljZSBcIiVzXCIiLAotCQkgICAgICAgbmFtZSk7
Ci0gIGNvbnN0IGVudW0gZ3J1Yl9kaXNrX2Rldl9pZCBpZCA9IGRpc2stPmRldi0+aWQ7Ci0gIC8q
IFRoZSBmb2xsb3dpbmcgYXNzaWdubWVudCBpcyBvbmx5IHNvdW5kIGlmIHRoZSBkZXZpY2UgaXMg
aW5kZWVkIGEKLSAgICAgYmlvc2Rpc2suICBUaGUgY2FsbGVyIG11c3QgY2hlY2sgdGhlIHJldHVy
biB2YWx1ZS4gICovCi0gIGlmIChkaXNrbnVtKQotICAgICpkaXNrbnVtID0gZGlzay0+aWQ7Ci0g
IGdydWJfZGlza19jbG9zZSAoZGlzayk7Ci0gIGlmIChpZCAhPSBHUlVCX0RJU0tfREVWSUNFX0JJ
T1NESVNLX0lEKQotICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfREVWSUNFLCAi
JXMgaXMgbm90IGEgQklPUyBkaXNrIiwgbmFtZSk7Ci0gIHJldHVybiBHUlVCX0VSUl9OT05FOwot
fQotCi0vKiBHaXZlbiBhIEJJT1MgZGlzayBudW1iZXIsIHJldHVybnMgaXRzIEdSVUIgZGV2aWNl
IG5hbWUgaWYgaXQgZXhpc3RzLgotICAgSWYgdGhlIGNhbGwgc3VjY2VlZHMsIHRoZSByZXN1bHRp
bmcgZGV2aWNlIHN0cmluZyBtdXN0IGJlIGZyZWVkLgotICAgRm9yIG5vbmV4aXN0aW5nIEJJT1Mg
ZGlzayBudW1iZXJzLCB0aGlzIGZ1bmN0aW9uIHJldHVybnMKLSAgIEdSVUJfRVJSX1VOS05PV05f
REVWSUNFLiAgKi8KLXN0YXRpYyBncnViX2Vycl90Ci1yZXZwYXJzZV9iaW9zZGlzayAoY29uc3Qg
Z3J1Yl91aW50OF90IGRudW0sIGNvbnN0IGNoYXIgKipvdXRwdXQpCi17Ci0gIGludCBmb3VuZCA9
IDA7Ci0gIGF1dG8gaW50IGZpbmQgKGNvbnN0IGNoYXIgKm5hbWUpOwotICBpbnQgZmluZCAoY29u
c3QgY2hhciAqbmFtZSkKLSAgewotICAgIGNvbnN0IGdydWJfZGlza190IGRpc2sgPSBncnViX2Rp
c2tfb3BlbiAobmFtZSk7Ci0gICAgaWYgKCEgZGlzaykKLSAgICAgIHJldHVybiAwOwotICAgIGlm
IChkaXNrLT5pZCA9PSBkbnVtICYmIGRpc2stPmRldi0+aWQgPT0gR1JVQl9ESVNLX0RFVklDRV9C
SU9TRElTS19JRCkKLSAgICAgIHsKLQlmb3VuZCA9IDE7Ci0JaWYgKG91dHB1dCkKLQkgICpvdXRw
dXQgPSBncnViX3N0cmR1cCAobmFtZSk7Ci0gICAgICB9Ci0gICAgZ3J1Yl9kaXNrX2Nsb3NlIChk
aXNrKTsKLSAgICByZXR1cm4gZm91bmQ7Ci0gIH0KLQotICBncnViX2Rpc2tfZGV2X2l0ZXJhdGUg
KGZpbmQpOwotICBpZiAoZm91bmQpCi0gICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Ci0gIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9VTktOT1dOX0RFVklDRSwgIkJJT1MgZGlzayAlMDJ4IG5v
dCBmb3VuZCIsCi0JCSAgICAgZG51bSk7Ci19Ci0KIC8qIEdpdmVuIGEgR1JVQi1saWtlIGRldmlj
ZSBuYW1lIGFuZCBhIGNvbnZlbmllbnQgbG9jYXRpb24sIHN0b3JlcyB0aGUKICAgIHJlbGF0ZWQg
QklPUyBkaXNrIG51bWJlci4gIEFjY2VwdHMgZGV2aWNlcyBsaWtlIFwoKGZ8aClkTlwpLCB3aXRo
CiAgICAwIDw9IE4gPCAxMjguICAqLwpAQCAtMjM4LDE1ICsxODIsMTMgQEAgbGlzdF9tYXBwaW5n
cyAodm9pZCkKICAgZHJpdmVtYXBfbm9kZV90ICpjdXJub2RlID0gbWFwX2hlYWQ7CiAgIHdoaWxl
IChjdXJub2RlKQogICAgIHsKLSAgICAgIGNvbnN0IGNoYXIgKmRuYW1lID0gMDsKLSAgICAgIGdy
dWJfZXJyX3QgZXJyID0gcmV2cGFyc2VfYmlvc2Rpc2sgKGN1cm5vZGUtPnJlZGlydG8sICZkbmFt
ZSk7Ci0gICAgICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCi0JcmV0dXJuIGVycjsKLSAgICAg
IGdydWJfcHJpbnRmICgiJWNEICMlLTN1ICgweCUwMngpICAgICAgICVzXG4iLAorICAgICAgZ3J1
Yl9wcmludGYgKCIlY0QgIyUtM3UgKDB4JTAyeCkgICAgICAgJWNkJWRcbiIsCiAJCSAgIChjdXJu
b2RlLT5uZXdkcml2ZSAmIDB4ODApID8gJ0gnIDogJ0YnLAotCQkgICBjdXJub2RlLT5uZXdkcml2
ZSAmIDB4N0YsIGN1cm5vZGUtPm5ld2RyaXZlLCBkbmFtZSk7CisJCSAgIGN1cm5vZGUtPm5ld2Ry
aXZlICYgMHg3RiwgY3Vybm9kZS0+bmV3ZHJpdmUsIAorCQkgICAoY3Vybm9kZS0+cmVkaXJ0byAm
IDB4ODApID8gJ2gnIDogJ2YnLAorCQkgICBjdXJub2RlLT5yZWRpcnRvICYgMHg3RgorCQkgICAp
OwogICAgICAgY3Vybm9kZSA9IGN1cm5vZGUtPm5leHQ7Ci0gICAgICBncnViX2ZyZWUgKChjaGFy
ICopIGRuYW1lKTsKICAgICB9CiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQpAQCAtMjg2LDE3
ICsyMjgsMTEgQEAgZ3J1Yl9jbWRfZHJpdmVtYXAgKHN0cnVjdCBncnViX2V4dGNtZCAqY21kLCBp
bnQgYXJnYywgY2hhciAqKmFyZ3MpCiAgIGlmIChhcmdjICE9IDIpCiAgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgInR3byBhcmd1bWVudHMgcmVxdWlyZWQiKTsK
IAotICBlcnIgPSBwYXJzZV9iaW9zZGlzayAoYXJnc1swXSwgJm1hcGZyb20pOworICBlcnIgPSB0
cnlwYXJzZV9kaXNrc3RyaW5nIChhcmdzWzBdLCAmbWFwZnJvbSk7CiAgIGlmIChlcnIgIT0gR1JV
Ql9FUlJfTk9ORSkKICAgICByZXR1cm4gZXJyOwogCi0gIC8qIFdoZW4gc3dhcHBpbmcgd2UgcmVx
dWlyZSBib3RoIGRldmljZXMgdG8gYmUgQklPUyBkaXNrcywgYnV0IHdoZW4KLSAgICAgcGVyZm9y
bWluZyBkaXJlY3QgbWFwcGluZ3Mgd2Ugb25seSByZXF1aXJlIHRoZSAybmQgYXJndW1lbnQgdG8g
bG9vawotICAgICBsaWtlIGEgQklPUyBkaXNrIGluIG9yZGVyIHRvIHJlc29sdmUgaXQgaW50byBh
IEJJT1MgZGlzayBudW1iZXIuICAqLwotICBpZiAoY21kLT5zdGF0ZVtPUFRJRFhfU1dBUF0uc2V0
KQotICAgIGVyciA9IHBhcnNlX2Jpb3NkaXNrIChhcmdzWzFdLCAmbWFwdG8pOwotICBlbHNlCi0g
ICAgZXJyID0gdHJ5cGFyc2VfZGlza3N0cmluZyAoYXJnc1sxXSwgJm1hcHRvKTsKKyAgZXJyID0g
dHJ5cGFyc2VfZGlza3N0cmluZyAoYXJnc1sxXSwgJm1hcHRvKTsKICAgaWYgKGVyciAhPSBHUlVC
X0VSUl9OT05FKQogICAgIHJldHVybiBlcnI7CiAKZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2kzODYv
cGMvZHJpdmVtYXBfaW50MTNoLlMgYi9jb21tYW5kcy9pMzg2L3BjL2RyaXZlbWFwX2ludDEzaC5T
CmluZGV4IDIzYjczMDIuLjMyODQ1OWEgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2kzODYvcGMvZHJp
dmVtYXBfaW50MTNoLlMKKysrIGIvY29tbWFuZHMvaTM4Ni9wYy9kcml2ZW1hcF9pbnQxM2guUwpA
QCAtMjcsNiArMjcsMTEgQEAKIAogLyogVGhlIHJlcGxhY2VtZW50IGludDEzIGhhbmRsZXIuICAg
UHJlc2VydmUgYWxsIHJlZ2lzdGVycy4gICovCiBGVU5DVElPTihncnViX2RyaXZlbWFwX2hhbmRs
ZXIpCisJLyogU2F2ZSAlZHggZm9yIGZ1dHVyZSByZXN0b3JlLiAqLworCXB1c2ggCSVkeAorCS8q
IFB1c2ggZmxhZ3MuIFVzZWQgdG8gc2ltdWxhdGUgaW50ZXJydXB0IHdpdGggb3JpZ2luYWwgZmxh
Z3MuICovCisJcHVzaGYKKwogCS8qIE1hcCB0aGUgZHJpdmUgbnVtYmVyIChhbHdheXMgaW4gREwp
LiAgKi8KIAlwdXNoCSVheAogCXB1c2gJJWJ4CkBAIC00NiwxNiArNTEsMTkgQEAgbm90X2ZvdW5k
OgogCXBvcAklYngKIAlwb3AJJWF4CiAKLQkvKiBVcG9uIGFycml2YWwgdG8gdGhpcyBwb2ludCB0
aGUgc3RhY2sgbXVzdCBiZSBleGFjdGx5IGxpa2UgYXQgZW50cnkuCi0JICAgVGhpcyBsb25nIGp1
bXAgd2lsbCB0cmFuc2ZlciB0aGUgY2FsbGVyJ3Mgc3RhY2sgdG8gdGhlIG9sZCBJTlQxMwotCSAg
IGhhbmRsZXIsIHRodXMgbWFraW5nIGl0IHJldHVybiBkaXJlY3RseSB0byB0aGUgb3JpZ2luYWwg
Y2FsbGVyLiAgKi8KLQkuYnl0ZQkweGVhCisJLyogbGNhbGwgICovCisJLmJ5dGUJMHg5YQogCiAv
KiBGYXIgcG9pbnRlciB0byB0aGUgb2xkIGhhbmRsZXIuICBTdG9yZWQgYXMgYSBDUzpJUCBpbiB0
aGUgc3R5bGUgb2YgcmVhbC1tb2RlCiAgICBJVlQgZW50cmllcyAodGh1cyBQSTpTQyBpbiBtZW0p
LiAgKi8KIFZBUklBQkxFKGdydWJfZHJpdmVtYXBfb2xkaGFuZGxlcikKIAkud29yZCAweDAsIDB4
MAogCisJLyogUmVzdG9yZSAlZHguICovCisJcG9wICVkeAorCWlyZXQKKwkKKwogLyogVGhpcyBs
YWJlbCBNVVNUIGJlIGF0IHRoZSBlbmQgb2YgdGhlIGNvcGllZCBibG9jaywgc2luY2UgdGhlIGlu
c3RhbGxlciBjb2RlCiAgICByZXNlcnZlcyBhZGRpdGlvbmFsIHNwYWNlIGZvciBtYXBwaW5ncyBh
dCBydW50aW1lIGFuZCBjb3BpZXMgdGhlbSBvdmVyIGl0LiAgKi8KIC5hbGlnbiAyCg==
--001636c5ad0d3235fd046b33b701--


