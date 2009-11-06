Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N6QgW-0002BK-28
	for mharc-grub-devel@gnu.org; Fri, 06 Nov 2009 10:25:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N6QgT-0002Az-BZ
	for grub-devel@gnu.org; Fri, 06 Nov 2009 10:25:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N6QgN-0002AP-RJ
	for grub-devel@gnu.org; Fri, 06 Nov 2009 10:25:03 -0500
Received: from [199.232.76.173] (port=39925 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N6QgN-0002AM-MZ
	for grub-devel@gnu.org; Fri, 06 Nov 2009 10:24:59 -0500
Received: from mail-px0-f203.google.com ([209.85.216.203]:57579)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1N6QgN-0004yU-AF
	for grub-devel@gnu.org; Fri, 06 Nov 2009 10:24:59 -0500
Received: by pxi41 with SMTP id 41so763179pxi.24
	for <grub-devel@gnu.org>; Fri, 06 Nov 2009 07:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=GY6a5t15nyW3MSRIufJXrzFE03LvR52Csbk6juhmJ40=;
	b=KdMCmlabVusomyYeQIVbD+L2Yoyd102rL42nbN1VWcaGtkSb0WivKwsKwCjamijlVs
	9m7bBDpM5FGgTtIPaeRKolcP4L3tWtMzV5EqFQo5vmQlIzp8wRjmnSF/IuGtr9vhEhi0
	JS95NuLcGK+cNuTD4Syxr0nA/K+u58ecFG4W8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=t8kCyqJIMXVSxviAdE8BzzMcQDQ14wqQFGgfUho5whyMNHpNuiWktrA5LWkr4ft2sx
	EiBFR2y2v7hPCtECCY2n1Uung8M3Zr5u6fYpZsbzela+IIma8qFTTjdG9/h2K6DfUq15
	Ee/mnrKTYyKvyCkjdt741WGIBNGnpggRh1NIE=
MIME-Version: 1.0
Received: by 10.142.248.38 with SMTP id v38mr466105wfh.280.1257521096903; Fri, 
	06 Nov 2009 07:24:56 -0800 (PST)
In-Reply-To: <d019d53c0911050033l3e74b3cfs42c0cea51fc1e396@mail.gmail.com>
References: <d019d53c0911050033l3e74b3cfs42c0cea51fc1e396@mail.gmail.com>
Date: Fri, 6 Nov 2009 20:54:56 +0530
Message-ID: <d019d53c0911060724u6824be52ra6c53466c1588759@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00504502ce54474d360477b5723d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: bug in parsing escaped characters in dquoted string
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
X-List-Received-Date: Fri, 06 Nov 2009 15:25:05 -0000

--00504502ce54474d360477b5723d
Content-Type: text/plain; charset=ISO-8859-1

New patch for the same, with missing ChangeLog entry added.



-- 
bvk.chaitanya

--00504502ce54474d360477b5723d
Content-Type: application/octet-stream; 
	name="escaped-dquote-in-dquote-string.patch"
Content-Disposition: attachment; 
	filename="escaped-dquote-in-dquote-string.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g1p3cmwb1

SW5kZXg6IGtlcm4vcGFyc2VyLmMKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0ga2Vybi9wYXJzZXIuYwkocmV2aXNp
b24gMjY4MikKKysrIGtlcm4vcGFyc2VyLmMJKHdvcmtpbmcgY29weSkKQEAgLTM5LDcgKzM5LDEw
IEBACiAKICAgeyBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUsIEdSVUJfUEFSU0VSX1NUQVRFX1RF
WFQsICdcIicsIDB9LAogICB7IEdSVUJfUEFSU0VSX1NUQVRFX0RRVU9URSwgR1JVQl9QQVJTRVJf
U1RBVEVfUVZBUiwgJyQnLCAwfSwKKyAgeyBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUsIEdSVUJf
UEFSU0VSX1NUQVRFX1FFU0MsICdcXCcsIDF9LAogCisgIHsgR1JVQl9QQVJTRVJfU1RBVEVfUUVT
QywgR1JVQl9QQVJTRVJfU1RBVEVfRFFVT1RFLCAwLCAxfSwKKwogICB7IEdSVUJfUEFSU0VSX1NU
QVRFX1ZBUiwgR1JVQl9QQVJTRVJfU1RBVEVfVkFSTkFNRTIsICd7JywgMH0sCiAgIHsgR1JVQl9Q
QVJTRVJfU1RBVEVfVkFSLCBHUlVCX1BBUlNFUl9TVEFURV9WQVJOQU1FLCAwLCAxfSwKICAgeyBH
UlVCX1BBUlNFUl9TVEFURV9WQVJOQU1FLCBHUlVCX1BBUlNFUl9TVEFURV9URVhULCAnICcsIDF9
LApAQCAtMTgyLDYgKzE4NSwxNCBAQAogCQkgICAgICAoKmFyZ2MpKys7CiAJCSAgICB9CiAJCX0K
KwkgICAgICBlbHNlIGlmIChzdGF0ZSA9PSBHUlVCX1BBUlNFUl9TVEFURV9RRVNDCisJCSAgICAg
ICAmJiBuZXdzdGF0ZSA9PSBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUgJiYgdXNlID09ICciJykK
KwkJeworCQkgIC8qIElmIGVzY2FwZWQgZG91YmxlIHF1b3RlIGluIGRvdWJsZSBxdW90ZWQgc3Ry
aW5nCisJCSAgICAgaXMgZm91bmQsIG92ZXJ3cml0ZSBpdCBvbiBiYWNrc2xhc2ggY2hhcmFjdGVy
IGF0CisJCSAgICAgdG9wLiAgKi8KKwkJICAqKGJwIC0gMSkgPSB1c2U7CisJCX0KIAkgICAgICBl
bHNlIGlmICh1c2UpCiAJCSooYnArKykgPSB1c2U7CiAJICAgIH0KSW5kZXg6IGluY2x1ZGUvZ3J1
Yi9wYXJzZXIuaAo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09Ci0tLSBpbmNsdWRlL2dydWIvcGFyc2VyLmgJKHJldmlzaW9u
IDI2ODIpCisrKyBpbmNsdWRlL2dydWIvcGFyc2VyLmgJKHdvcmtpbmcgY29weSkKQEAgLTI5LDYg
KzI5LDcgQEAKICAgewogICAgIEdSVUJfUEFSU0VSX1NUQVRFX1RFWFQgPSAxLAogICAgIEdSVUJf
UEFSU0VSX1NUQVRFX0VTQywKKyAgICBHUlVCX1BBUlNFUl9TVEFURV9RRVNDLAogICAgIEdSVUJf
UEFSU0VSX1NUQVRFX1FVT1RFLAogICAgIEdSVUJfUEFSU0VSX1NUQVRFX0RRVU9URSwKICAgICBH
UlVCX1BBUlNFUl9TVEFURV9WQVIsCkluZGV4OiBDaGFuZ2VMb2cKPT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0gQ2hh
bmdlTG9nCShyZXZpc2lvbiAyNjgyKQorKysgQ2hhbmdlTG9nCSh3b3JraW5nIGNvcHkpCkBAIC0x
LDMgKzEsMTAgQEAKKzIwMDktMTEtMDYgIEJWSyBDaGFpdGFueWEgIDxidmsuZ3JvdXBzQGdtYWls
LmNvbT4KKworCSogaW5jbHVkZS9ncnViL3BhcnNlci5oOiBGaXggZXNjYXBlZCBkb3VibGUgcXVv
dGUgcGFyc2luZyBpbgorCWRvdWJsZSBxdW90ZWQgc3RyaW5ncy4KKwkqIGtlcm4vcGFyc2VyLmM6
IExpa2V3aXNlLgorCSogc2NyaXB0L3NoL2xleGVyLmM6IExpa2V3aXNlLgorCiAyMDA5LTExLTA0
ICBGZWxpeCBaaWVsY2tlICA8ZnppZWxja2VAei01MS5kZT4KIAogCSogY29uZmlndXJlLmFjIChB
Q19QUkVSRVEpOiBCdW1wIHRvIDIuNTlkLgpJbmRleDogc2NyaXB0L3NoL2xleGVyLmMKPT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PQotLS0gc2NyaXB0L3NoL2xleGVyLmMJKHJldmlzaW9uIDI2ODIpCisrKyBzY3JpcHQvc2gv
bGV4ZXIuYwkod29ya2luZyBjb3B5KQpAQCAtMjk4LDYgKzI5OCwxMyBAQAogCQkgIGlmIChicmVh
a291dCkKIAkJICAgIGJyZWFrOwogCQl9CisJICAgICAgLyogSWYgZXNjYXBlZCBkb3VibGUgcXVv
dGUgaW4gZG91YmxlIHF1b3RlZCBzdHJpbmcgaXMKKwkJIGZvdW5kLCByZW1vdmUgYmFja3NsYXNo
IGNoYXJhY3RlciBmcm9tIHRvcC4gICovCisJICAgICAgZWxzZSBpZiAobmV3c3RhdGUgPT0gR1JV
Ql9QQVJTRVJfU1RBVEVfRFFVT1RFCisJCSAgICAgICAmJiBzdGF0ZS0+c3RhdGUgPT0gR1JVQl9Q
QVJTRVJfU1RBVEVfUUVTQyAmJiB1c2UgPT0gJyInKQorCQl7CisJCSAgYnVmcG9zLS07CisJCX0K
IAogCSAgICAgIGlmICh1c2UpCiAJCXsK
--00504502ce54474d360477b5723d--


