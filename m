Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOZLl-0003Oz-Ce
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 15:00:01 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57085)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOZLi-0003Of-Rc
	for grub-devel@gnu.org; Sun, 29 Apr 2012 15:00:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOZLh-000148-2H
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:59:58 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:57983)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOZLg-00013c-RI
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:59:57 -0400
Received: by qcsd16 with SMTP id d16so1308061qcs.0
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 11:59:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Iob/uzcTHDfNr19QEz3lpc/bTlRkc/+LKjnI3IHuQ7k=;
	b=fmfP/ZVTXcvZl2GLnOMlfNmlfJQ03oxFzSWPQdOX2bDz1Nn65AUSTfsUhnsgO0g2AE
	Ikt57rq9WDSBoCfMZ/eYzX3HhDW0wRGETTikHPNenO9FKExP2AsCsEJf8QwMaZjhBHlT
	7SN0+R4v3kPHiNwr33X/FBuXpm/9Vm/8tYQoEsNbXhKdeW3D7POYsx76b6qZIpUddfsC
	vYNP9feUYRak5velv7aUfCM2rnsJtU6LTk5Aj0+tB2UowcUInoYEu91SO6dHfFFKWj1X
	DogM602c/Kd1OPwPQRtY1Xo54yMPAtH9canz4MaE1bmMLWTkUbqP5KnDEV/0aXGRVpcj
	uy1g==
MIME-Version: 1.0
Received: by 10.229.137.79 with SMTP id v15mr4636103qct.142.1335725993834;
	Sun, 29 Apr 2012 11:59:53 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sun, 29 Apr 2012 11:59:53 -0700 (PDT)
In-Reply-To: <CAF-6-Q1fTCb_rXotzdtvspA76=0kohLyOG17FH0n8PU-1k+Lhg@mail.gmail.com>
References: <CAF-6-Q1eTKB3+fVS2aLeCqTozmzib0m1siHqDzr_NBV7hy8Ssg@mail.gmail.com>
	<4F9D6D77.6090604@gmail.com>
	<CAF-6-Q10CVuCyw=5U=M2vfkCavifaTOR5_-jTfv8RNx2NMQogA@mail.gmail.com>
	<4F9D8A01.2060809@gmail.com>
	<CAF-6-Q1fTCb_rXotzdtvspA76=0kohLyOG17FH0n8PU-1k+Lhg@mail.gmail.com>
Date: Mon, 30 Apr 2012 02:59:53 +0800
Message-ID: <CAF-6-Q3Je0CkqDM8z06sSqCpwCgr24ehUzX+VvQo_jYmBYSjAQ@mail.gmail.com>
Subject: Re: [PATCH] bug fix for bootp
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00235452f49061389304bed5f14e
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Sun, 29 Apr 2012 19:00:00 -0000

--00235452f49061389304bed5f14e
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

2012/4/30 Bean <bean123ch@gmail.com>:
> 2012/4/30 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> On 29.04.2012 20:26, Bean wrote:
>>> Hi,
>>>
>>> It should be ok, since it's inside =A0 =A0FOR_NET_NETWORK_LEVEL_INTERFA=
CES
>>> (inf) loop and compare inf->hwaddress.mac to the current dhcp response
>>> packet.
>> It's not. You return even if packet didn't match.
>
> Hi,
>
> Oh i see, i forget about the return a few lines beyond.

Hi,

oh, there seems to be a missing grub_netbuff_free here as well, pls
check if this is ok.

--=20
Best wishes
Bean

--00235452f49061389304bed5f14e
Content-Type: text/plain; charset=US-ASCII; name="bootp.txt"
Content-Disposition: attachment; filename="bootp.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_h1mgoh3c1

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9uZXQvaXAuYycKLS0tIGdydWItY29yZS9uZXQv
aXAuYwkyMDEyLTAyLTA5IDIyOjQzOjQzICswMDAwCisrKyBncnViLWNvcmUvbmV0L2lwLmMJMjAx
Mi0wNC0yOSAxODo1Njo1NyArMDAwMApAQCAtMjQwLDcgKzI0MCw3IEBACiAJRk9SX05FVF9ORVRX
T1JLX0xFVkVMX0lOVEVSRkFDRVMgKGluZikKIAkgIGlmIChpbmYtPmNhcmQgPT0gY2FyZAogCSAg
ICAgICYmIGluZi0+YWRkcmVzcy50eXBlID09IEdSVUJfTkVUX05FVFdPUktfTEVWRUxfUFJPVE9D
T0xfREhDUF9SRUNWCi0JICAgICAgJiYgZ3J1Yl9uZXRfaHdhZGRyX2NtcCAoJmluZi0+aHdhZGRy
ZXNzLCBod2FkZHJlc3MpID09IDApCisJICAgICAgJiYgaW5mLT5od2FkZHJlc3MudHlwZSA9PSBH
UlVCX05FVF9MSU5LX0xFVkVMX1BST1RPQ09MX0VUSEVSTkVUKQogCSAgICB7CiAJICAgICAgaWYg
KHVkcGgtPmNoa3N1bSkKIAkJewpAQCAtMjU3LDE4ICsyNTcsMjUgQEAKIAkJCQkgICAgIkV4cGVj
dGVkICV4LCBnb3QgJXhcbiIsIAogCQkJCSAgICBncnViX2JlX3RvX2NwdTE2IChleHBlY3RlZCks
CiAJCQkJICAgIGdydWJfYmVfdG9fY3B1MTYgKGNoaykpOwotCQkgICAgICBncnViX25ldGJ1ZmZf
ZnJlZSAobmIpOwotCQkgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKKwkJICAgICAgYnJlYWs7
CiAJCSAgICB9CiAJCSAgdWRwaC0+Y2hrc3VtID0gY2hrOwogCQl9CiAKIAkgICAgICBlcnIgPSBn
cnViX25ldGJ1ZmZfcHVsbCAobmIsIHNpemVvZiAoKnVkcGgpKTsKIAkgICAgICBpZiAoZXJyKQot
CQlyZXR1cm4gZXJyOwotCSAgICAgIGdydWJfbmV0X3Byb2Nlc3NfZGhjcCAobmIsIGluZi0+Y2Fy
ZCk7Ci0JICAgICAgZ3J1Yl9uZXRidWZmX2ZyZWUgKG5iKTsKLQkgICAgICByZXR1cm4gR1JVQl9F
UlJfTk9ORTsKKwkJeworCQkgIGdydWJfbmV0YnVmZl9mcmVlIChuYik7CisJCSAgcmV0dXJuIGVy
cjsKKwkJfQorCSAgICAgIHN0cnVjdCBncnViX25ldF9ib290cF9wYWNrZXQgKmRoY3AgPQorCQko
c3RydWN0IGdydWJfbmV0X2Jvb3RwX3BhY2tldCAqKSBuYi0+ZGF0YTsKKwkgICAgICBpZiAoZ3J1
Yl9tZW1jbXAoaW5mLT5od2FkZHJlc3MubWFjLCAmZGhjcC0+bWFjX2FkZHIsCisJCQkgICAgICBz
aXplb2YoaW5mLT5od2FkZHJlc3MubWFjKSkgPT0gMCkKKwkJeworCQkgIGdydWJfbmV0X3Byb2Nl
c3NfZGhjcCAobmIsIGluZi0+Y2FyZCk7CisJCSAgYnJlYWs7CisJCX0KIAkgICAgfQogCWdydWJf
bmV0YnVmZl9mcmVlIChuYik7CiAJcmV0dXJuIEdSVUJfRVJSX05PTkU7Cgo=
--00235452f49061389304bed5f14e--

