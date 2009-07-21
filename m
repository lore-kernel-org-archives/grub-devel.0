Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTLX4-0003JQ-6z
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2009 16:01:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTLX2-0003Gh-CY
	for grub-devel@gnu.org; Tue, 21 Jul 2009 16:01:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTLWx-00039j-Oa
	for grub-devel@gnu.org; Tue, 21 Jul 2009 16:01:47 -0400
Received: from [199.232.76.173] (port=35222 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTLWx-00039Y-Ku
	for grub-devel@gnu.org; Tue, 21 Jul 2009 16:01:43 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:60391)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTLWw-0005ff-Vc
	for grub-devel@gnu.org; Tue, 21 Jul 2009 16:01:43 -0400
Received: by bwz19 with SMTP id 19so3510496bwz.42
	for <grub-devel@gnu.org>; Tue, 21 Jul 2009 13:01:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=4YlNRJXKv2Jd4CtmJB9rSiSH70ZvijVbK69ywTAT2YA=;
	b=tgITo2G6PaAhEWoFktbdh7eP7Ry/IVyFoGcy1Ftp7G7GZwstUcpqOEle6K3keQo7JA
	FiSJSRFZReLYssxw/g3S/fjy+LpxArcLoAlwqTAZc2EwTGvZLyHCLy4yuSAd+dLfJTS7
	HDlHlAki3y3KZ6YRwFaFPozCasikT4GFmBprQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=G2smE+iQQT9hCWuHtBG8SrAMYIHga5nD7JAu5x7rXIG551WFVGa/JYADehIqzb2WtE
	yaeJuLTbBt/Ue6AoMPbJ7V2PZKp7Ut7DV4AkJeS+XM7pZjyPAlxez4eU2mdcmjXKjAib
	DOTqnHM8qmU6thz9GndmRpE2wjpvE8Whj+bY4=
MIME-Version: 1.0
Received: by 10.204.53.72 with SMTP id l8mr35529bkg.171.1248206500255; Tue, 21 
	Jul 2009 13:01:40 -0700 (PDT)
In-Reply-To: <1248196443.27068.86.camel@mj>
References: <d7ead6de0907210603k86cf85er4daefb95915e9f22@mail.gmail.com>
	<1248196443.27068.86.camel@mj>
Date: Tue, 21 Jul 2009 22:01:40 +0200
Message-ID: <d7ead6de0907211301m203528aag9316b1538a0229ab@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5b2d70dda9c046f3cb955
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UUID support for UFS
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
X-List-Received-Date: Tue, 21 Jul 2009 20:01:48 -0000

--001636c5b2d70dda9c046f3cb955
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 21, 2009 at 7:14 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Tue, 2009-07-21 at 15:03 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> + =A0 =A0 =A0grub_sprintf (*uuid, "%08lx%08lx",
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 (unsigned long) grub_le_to_cpu32 (=
data->sblock.uuidhi),
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 (unsigned long) grub_le_to_cpu32 (=
data->sblock.uuidlow));
>
> unsigned long is 64-bit on x86_64. =A0unsigned int would do just fine
> here.
Ok
> I would add a dash between the numbers to make it more readable unless
> there is a precedent where the dash is not used.
If you look into /dev/ufsid/ then you'll see that it has no dash. This
is also a syntax used in
set FreeBSD.vfs.root.mountfrom=3Dufs:ufsid/<id>
So making it with dash would need additional conversion to pass it to FreeB=
SD
>
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5b2d70dda9c046f3cb955
Content-Type: text/plain; charset=US-ASCII; name="ufs.diff"
Content-Disposition: attachment; filename="ufs.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxf1wpc60

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAwMmQ1YWYxLi5mNzI3NWJk
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTMgQEAK
IDIwMDktMDctMjEgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CVVVSUQgc3VwcG9ydCBmb3IgVUZTCisJCisJKiBmcy91ZnMuYyAoZ3J1Yl91ZnNfc2Jsb2NrKTog
QWRkIHV1aWRoaSBhbmQgdXVpZGxvdy4KKwkoZ3J1Yl91ZnNfdXVpZCk6IE5ldyBmdW5jdGlvbi4K
KwkoZ3J1Yl91ZnNfZnMpOiBhZGQgLnV1aWQKKworMjAwOS0wNy0yMSAgVmxhZGltaXIgU2VyYmlu
ZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCiAJKiBmcy91ZnMuYyAoZ3J1Yl91ZnNfc2Jsb2Nr
KTogRml4IG9mZnNldCBvZiBtdGltZTIgd2hpY2ggd2FzIG9mZiBieQogCTEyOCBieXRlcwogCmRp
ZmYgLS1naXQgYS9mcy91ZnMuYyBiL2ZzL3Vmcy5jCmluZGV4IGM5NTMxYjUuLjMzNjUwN2MgMTAw
NjQ0Ci0tLSBhL2ZzL3Vmcy5jCisrKyBiL2ZzL3Vmcy5jCkBAIC04Nyw3ICs4NywxMCBAQCBzdHJ1
Y3QgZ3J1Yl91ZnNfc2Jsb2NrCiAKICAgLyogVGhlIHNpemUgb2YgZmlsZXN5c3RlbSBibG9ja3Mg
dG8gZGlzayBibG9ja3MuICAqLwogICBncnViX3VpbnQzMl90IGxvZzJfYmxrc3o7Ci0gIGdydWJf
dWludDhfdCB1bnVzZWQ2WzgwXTsKKyAgZ3J1Yl91aW50OF90IHVudXNlZDZbNDBdOworICBncnVi
X3VpbnQzMl90IHV1aWRoaTsKKyAgZ3J1Yl91aW50MzJfdCB1dWlkbG93OworICBncnViX3VpbnQ4
X3QgdW51c2VkN1szMl07CiAKICAgLyogSW5vZGVzIHN0b3JlZCBwZXIgY3lsaW5kZXIgZ3JvdXAu
ICAqLwogICBncnViX3VpbnQzMl90IGlub19wZXJfZ3JvdXA7CkBAIC05NSwxNCArOTgsMTQgQEAg
c3RydWN0IGdydWJfdWZzX3NibG9jawogICAvKiBUaGUgZnJhZ3MgcGVyIGN5bGluZGVyIGdyb3Vw
LiAgKi8KICAgZ3J1Yl91aW50MzJfdCBmcmFnc19wZXJfZ3JvdXA7CiAKLSAgZ3J1Yl91aW50OF90
IHVudXNlZDdbNDg4XTsKKyAgZ3J1Yl91aW50OF90IHVudXNlZDhbNDg4XTsKIAogICAvKiBWb2x1
bWUgbmFtZSBmb3IgVUZTMi4gICovCiAgIGdydWJfdWludDhfdCB2b2x1bWVfbmFtZVtHUlVCX1VG
U19WT0xOQU1FX0xFTl07Ci0gIGdydWJfdWludDhfdCB1bnVzZWQ4WzM2MF07CisgIGdydWJfdWlu
dDhfdCB1bnVzZWQ5WzM2MF07CiAKICAgZ3J1Yl91aW50NjRfdCBtdGltZTI7Ci0gIGdydWJfdWlu
dDhfdCB1bnVzZWQ5WzI5Ml07CisgIGdydWJfdWludDhfdCB1bnVzZWQxMFsyOTJdOwogCiAgIC8q
IE1hZ2ljIHZhbHVlIHRvIGNoZWNrIGlmIHRoaXMgaXMgcmVhbGx5IGEgVUZTIGZpbGVzeXN0ZW0u
ICAqLwogICBncnViX3VpbnQzMl90IG1hZ2ljOwpAQCAtNzM2LDYgKzczOSwzMyBAQCBncnViX3Vm
c19sYWJlbCAoZ3J1Yl9kZXZpY2VfdCBkZXZpY2UsIGNoYXIgKipsYWJlbCkKICAgcmV0dXJuIGdy
dWJfZXJybm87CiB9CiAKK3N0YXRpYyBncnViX2Vycl90CitncnViX3Vmc191dWlkIChncnViX2Rl
dmljZV90IGRldmljZSwgY2hhciAqKnV1aWQpCit7CisgIHN0cnVjdCBncnViX3Vmc19kYXRhICpk
YXRhOworICBncnViX2Rpc2tfdCBkaXNrID0gZGV2aWNlLT5kaXNrOworCisgIGdydWJfZGxfcmVm
IChteV9tb2QpOworCisgIGRhdGEgPSBncnViX3Vmc19tb3VudCAoZGlzayk7CisgIGlmIChkYXRh
KQorICAgIHsKKyAgICAgICp1dWlkID0gZ3J1Yl9tYWxsb2MgKDE2ICsgc2l6ZW9mICgnXDAnKSk7
CisgICAgICBncnViX3NwcmludGYgKCp1dWlkLCAiJTA4eCUwOHgiLAorCQkgICAgKHVuc2lnbmVk
KSBncnViX2xlX3RvX2NwdTMyIChkYXRhLT5zYmxvY2sudXVpZGhpKSwKKwkJICAgICh1bnNpZ25l
ZCkgZ3J1Yl9sZV90b19jcHUzMiAoZGF0YS0+c2Jsb2NrLnV1aWRsb3cpKTsKKyAgICB9CisgIGVs
c2UKKyAgICAqdXVpZCA9IE5VTEw7CisKKyAgZ3J1Yl9kbF91bnJlZiAobXlfbW9kKTsKKworICBn
cnViX2ZyZWUgKGRhdGEpOworCisgIHJldHVybiBncnViX2Vycm5vOworfQorCisKIC8qIEdldCBt
dGltZS4gICovCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl91ZnNfbXRpbWUgKGdydWJfZGV2aWNl
X3QgZGV2aWNlLCBncnViX2ludDMyX3QgKnRtKQpAQCAtNzY5LDYgKzc5OSw3IEBAIHN0YXRpYyBz
dHJ1Y3QgZ3J1Yl9mcyBncnViX3Vmc19mcyA9CiAgICAgLnJlYWQgPSBncnViX3Vmc19yZWFkLAog
ICAgIC5jbG9zZSA9IGdydWJfdWZzX2Nsb3NlLAogICAgIC5sYWJlbCA9IGdydWJfdWZzX2xhYmVs
LAorICAgIC51dWlkID0gZ3J1Yl91ZnNfdXVpZCwKICAgICAubXRpbWUgPSBncnViX3Vmc19tdGlt
ZSwKICAgICAubmV4dCA9IDAKICAgfTsK
--001636c5b2d70dda9c046f3cb955--


