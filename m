Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAQ8X-0002Yv-Im
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 11:06:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAQ8V-0002Yi-9N
	for grub-devel@gnu.org; Sat, 30 May 2009 11:06:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAQ8Q-0002Vk-LP
	for grub-devel@gnu.org; Sat, 30 May 2009 11:06:14 -0400
Received: from [199.232.76.173] (port=39179 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAQ8Q-0002VQ-Fa
	for grub-devel@gnu.org; Sat, 30 May 2009 11:06:10 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:63231)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAQ8P-0002FH-Cl
	for grub-devel@gnu.org; Sat, 30 May 2009 11:06:10 -0400
Received: by bwz5 with SMTP id 5so7313483bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 08:06:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=r7LP8M9E5oj1C5L2TEBjSi1ZUoqPkl1JOf/U4Xw6L2A=;
	b=PlhkUG5XT5IlZPpOzN2ochEaSw5HXan/4kJ8bqoN0r/2Q6sY4AOGf3kL5u8E4lFHIi
	ajRkU4eva596uZyeWzmWE8DXdu/7mAvzHN6klQKmTJpKob7zh44iekHcVdBFya4zMkNK
	ezouBcgEAiRDC7kdZu3Bw3eRySzPaT+r5M6z0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=kZG5pgzW6VLjRJ6qVKmVAtF///kffPx+SsWY2b7MyOdOu0AlmQ6eLIecbiZKjq/W8J
	Ft6LIVmSZZ4n9qUU9Nhz8KO7h57HkI1ZSvbJR//Iboz7btAQF3Y+es/FRq2hA50VbHEj
	GOr15UwdSqAeOHSIkQAXg2KIyytSSZXku6NKM=
MIME-Version: 1.0
Received: by 10.204.65.65 with SMTP id h1mr3629566bki.26.1243695967958; Sat, 
	30 May 2009 08:06:07 -0700 (PDT)
In-Reply-To: <d7ead6de0905300752r5818fd6eoc25a2b019bbb09d3@mail.gmail.com>
References: <d7ead6de0905300752r5818fd6eoc25a2b019bbb09d3@mail.gmail.com>
Date: Sat, 30 May 2009 17:06:07 +0200
Message-ID: <d7ead6de0905300806p27445693i9aaf21aa24871fd5@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5ad4d62a2aa046b2288fa
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 9/18] support small mcmodel when compiling 64-bit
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
X-List-Received-Date: Sat, 30 May 2009 15:06:15 -0000

--001636c5ad4d62a2aa046b2288fa
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sat, May 30, 2009 at 4:52 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> This patch allows 64-bit grub2 to be compiled on older cc/gcc although
> with limitation that it can't access memory beyond 4-GiB
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5ad4d62a2aa046b2288fa
Content-Type: text/x-patch; charset=US-ASCII; name="09_mcmodel.diff"
Content-Disposition: attachment; filename="09_mcmodel.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcggl3g0

ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCA2NjQ5Y2I5Li5i
ZDg5ZTRlIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0z
MzksMTggKzMzOSwyMyBAQCBmaQogaWYgdGVzdCAiJHRhcmdldF9jcHUiLSIkcGxhdGZvcm0iID0g
eDg2XzY0LWVmaTsgdGhlbgogICAjIFVzZSBsYXJnZSBtb2RlbCB0byBzdXBwb3J0IDRHIG1lbW9y
eQogICBBQ19DQUNIRV9DSEVDSyhbd2hldGhlciBvcHRpb24gLW1jbW9kZWw9bGFyZ2Ugd29ya3Nd
LCBncnViX2N2X2NjX21jbW9kZWwsIFsKLSAgICBDRkxBR1M9Ii1tNjQgLW1jbW9kZWw9bGFyZ2Ui
CisgICAgU0FWRURfQ0ZMQUdTPSRDRkxBR1MKKyAgICBDRkxBR1M9IiRDRkxBR1MgLW02NCAtbWNt
b2RlbD1sYXJnZSIKICAgICBBQ19DT01QSUxFX0lGRUxTRShbQUNfTEFOR19QUk9HUkFNKFtbXV0s
IFtbXV0pXSwKIAkJICAgICAgW2dydWJfY3ZfY2NfbWNtb2RlbD15ZXNdLAogCQkgICAgICBbZ3J1
Yl9jdl9jY19tY21vZGVsPW5vXSkKICAgXSkKLSAgaWYgdGVzdCAieCRncnViX2N2X2NjX25vX21j
bW9kZWwiID0geG5vOyB0aGVuCi0gICAgQUNfTVNHX0VSUk9SKFstbWNtb2RlbD1sYXJnZSBub3Qg
c3VwcG9ydGVkLCB1cGdyYWRlIHlvdXIgZ2NjXSkKKyAgaWYgdGVzdCAieCRncnViX2N2X2NjX21j
bW9kZWwiID0geG5vOyB0aGVuCisgICAgQ0ZMQUdTPSIkU0FWRURfQ0ZMQUdTIC1tNjQgLURNQ01P
REVMX1NNQUxMPTEiCisgICAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLURNQ01PREVM
X1NNQUxMPTEiICAgIAorICAgIEFDX01TR19XQVJOKFstbWNtb2RlbD1sYXJnZSBub3Qgc3VwcG9y
dGVkLiBZb3Ugd2FuJ3QgYmUgYWJsZSB0byB1c2UgdGhlIG1lbW9yeSBvdmVyIDRHaUIuIFVwZ3Jh
ZGUgeW91ciBnY2NdKQorICBlbHNlCisgICAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1Mg
LW1jbW9kZWw9bGFyZ2UiCiAgIGZpCiAKICAgIyBFRkkgd3JpdGVzIHRvIHN0YWNrIGJlbG93ICVy
c3AsIHdlIG11c3Qgbm90IHVzZSB0aGUgcmVkIHpvbmUKICAgQUNfQ0FDSEVfQ0hFQ0soW3doZXRo
ZXIgb3B0aW9uIC1tbm8tcmVkLXpvbmUgd29ya3NdLCBncnViX2N2X2NjX25vX3JlZF96b25lLCBb
Ci0gICAgQ0ZMQUdTPSItbTY0IC1tbm8tcmVkLXpvbmUiCisgICAgQ0ZMQUdTPSIkQ0ZMQUdTIC1t
NjQgLW1uby1yZWQtem9uZSIKICAgICBBQ19DT01QSUxFX0lGRUxTRShbQUNfTEFOR19QUk9HUkFN
KFtbXV0sIFtbXV0pXSwKIAkJICAgICAgW2dydWJfY3ZfY2Nfbm9fcmVkX3pvbmU9eWVzXSwKIAkJ
ICAgICAgW2dydWJfY3ZfY2Nfbm9fcmVkX3pvbmU9bm9dKQpAQCAtMzU5LDcgKzM2NCw3IEBAIGlm
IHRlc3QgIiR0YXJnZXRfY3B1Ii0iJHBsYXRmb3JtIiA9IHg4Nl82NC1lZmk7IHRoZW4KICAgICBB
Q19NU0dfRVJST1IoWy1tbm8tcmVkLXpvbmUgbm90IHN1cHBvcnRlZCwgdXBncmFkZSB5b3VyIGdj
Y10pCiAgIGZpCiAKLSAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW1jbW9kZWw9bGFy
Z2UgLW1uby1yZWQtem9uZSIKKyAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW1uby1y
ZWQtem9uZSIKIGZpCiAKICMKZGlmZiAtLWdpdCBhL2tlcm4vZWZpL21tLmMgYi9rZXJuL2VmaS9t
bS5jCmluZGV4IDQ2MzU3NzYuLjMwYjVhYjQgMTAwNjQ0Ci0tLSBhL2tlcm4vZWZpL21tLmMKKysr
IGIva2Vybi9lZmkvbW0uYwpAQCAtNjMsNyArNjMsOSBAQCBncnViX2VmaV9hbGxvY2F0ZV9wYWdl
cyAoZ3J1Yl9lZmlfcGh5c2ljYWxfYWRkcmVzc190IGFkZHJlc3MsCiAgIC8qIExpbWl0IHRoZSBt
ZW1vcnkgYWNjZXNzIHRvIGxlc3MgdGhhbiA0R0IgZm9yIDMyLWJpdCBwbGF0Zm9ybXMuICAqLwog
ICBpZiAoYWRkcmVzcyA+IDB4ZmZmZmZmZmYpCiAgICAgcmV0dXJuIDA7CisjZW5kaWYKICAgCisj
aWYgR1JVQl9UQVJHRVRfU0laRU9GX1ZPSURfUCA8IDggfHwgZGVmaW5lZCAoTUNNT0RFTF9TTUFM
TCkKICAgaWYgKGFkZHJlc3MgPT0gMCkKICAgICB7CiAgICAgICB0eXBlID0gR1JVQl9FRklfQUxM
T0NBVEVfTUFYX0FERFJFU1M7CkBAIC0yMTgsNyArMjIwLDcgQEAgZmlsdGVyX21lbW9yeV9tYXAg
KGdydWJfZWZpX21lbW9yeV9kZXNjcmlwdG9yX3QgKm1lbW9yeV9tYXAsCiAgICAgICAgZGVzYyA9
IE5FWFRfTUVNT1JZX0RFU0NSSVBUT1IgKGRlc2MsIGRlc2Nfc2l6ZSkpCiAgICAgewogICAgICAg
aWYgKGRlc2MtPnR5cGUgPT0gR1JVQl9FRklfQ09OVkVOVElPTkFMX01FTU9SWQotI2lmIEdSVUJf
VEFSR0VUX1NJWkVPRl9WT0lEX1AgPCA4CisjaWYgR1JVQl9UQVJHRVRfU0laRU9GX1ZPSURfUCA8
IDggfHwgZGVmaW5lZCAoTUNNT0RFTF9TTUFMTCkKIAkgICYmIGRlc2MtPnBoeXNpY2FsX3N0YXJ0
IDw9IDB4ZmZmZmZmZmYKICNlbmRpZgogCSAgJiYgZGVzYy0+cGh5c2ljYWxfc3RhcnQgKyBQQUdF
U19UT19CWVRFUyAoZGVzYy0+bnVtX3BhZ2VzKSA+IDB4MTAwMDAwCkBAIC0yMzQsNyArMjM2LDcg
QEAgZmlsdGVyX21lbW9yeV9tYXAgKGdydWJfZWZpX21lbW9yeV9kZXNjcmlwdG9yX3QgKm1lbW9y
eV9tYXAsCiAJICAgICAgZGVzYy0+cGh5c2ljYWxfc3RhcnQgPSAweDEwMDAwMDsKIAkgICAgfQog
CSAgCi0jaWYgR1JVQl9UQVJHRVRfU0laRU9GX1ZPSURfUCA8IDgKKyNpZiBHUlVCX1RBUkdFVF9T
SVpFT0ZfVk9JRF9QIDwgOCB8fCBkZWZpbmVkIChNQ01PREVMX1NNQUxMKQogCSAgaWYgKEJZVEVT
X1RPX1BBR0VTIChmaWx0ZXJlZF9kZXNjLT5waHlzaWNhbF9zdGFydCkKIAkgICAgICArIGZpbHRl
cmVkX2Rlc2MtPm51bV9wYWdlcwogCSAgICAgID4gQllURVNfVE9fUEFHRVMgKDB4MTAwMDAwMDAw
TEwpKQo=
--001636c5ad4d62a2aa046b2288fa--


