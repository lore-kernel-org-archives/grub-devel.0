Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KN3NL-0005zd-Lt
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2008 06:21:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KN3NJ-0005zW-8i
	for grub-devel@gnu.org; Sun, 27 Jul 2008 06:21:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KN3NH-0005zK-2t
	for grub-devel@gnu.org; Sun, 27 Jul 2008 06:21:12 -0400
Received: from [199.232.76.173] (port=46716 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KN3NG-0005zH-Nr
	for grub-devel@gnu.org; Sun, 27 Jul 2008 06:21:10 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:1186)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KN3NG-0007zc-4B
	for grub-devel@gnu.org; Sun, 27 Jul 2008 06:21:10 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1827083tia.10
	for <grub-devel@gnu.org>; Sun, 27 Jul 2008 03:21:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=DCwvqe+f8k++XvaNTfXziRFGzAGDnr2XLq73h3nt8D4=;
	b=odOT32txTDsLzsHl7H8XvbDghj2lWxiw3UNxhC+QO3DQt5RVRZnW+3GvQYue4b1Oq3
	T3itZ+mCyFu/WHbo5U2E+T4UlQQJKgGvilOdsYHBmNi1PcVo0/AN2riXcrNn0SA1WDKJ
	35dydpJw9HzP9MwitwFKha16qM3Ps1gm1zWW4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=LejyOETuPMS/efhhbDMbnRx1RaA2xC+zqF9WSEsQ7V3sMUe5PZZ52jhMcyGfN+X0GZ
	D6MkVBYM1rHMFMoREgOUp4Or1sBshkCrjeaZ2qsDd8OkkcDBNQJN5ySMYSXb7Cjy8Gmg
	xRi6ITY7B5lpghcf/oPUYW2xE/uuSJL4y4wB8=
Received: by 10.110.16.13 with SMTP id 13mr4270872tip.24.1217154068250;
	Sun, 27 Jul 2008 03:21:08 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 27 Jul 2008 03:21:08 -0700 (PDT)
Message-ID: <ca0f59980807270321q32deb331maa0d88bcc5db0112@mail.gmail.com>
Date: Sun, 27 Jul 2008 18:21:08 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807270306l2964bc8bvf934fd032f64f994@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_30964_12449243.1217154068239"
References: <8d4ac6e00807261856p516c884eldb3ca1c1cda3b37b@mail.gmail.com>
	<1217144855.16601.51.camel@ct>
	<ca0f59980807270306l2964bc8bvf934fd032f64f994@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: "Out of Partition" error on XFS still occuring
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
X-List-Received-Date: Sun, 27 Jul 2008 10:21:14 -0000

------=_Part_30964_12449243.1217154068239
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Jul 27, 2008 at 6:06 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This problem is caused by the previous patch, it expands the size of
> grub_xfs_dir_header:
>
> struct grub_xfs_dir_header
> {
>  grub_uint8_t count;
>  grub_uint8_t i8count;
>  union
>  {
>    grub_uint32_t i4;
>    grub_uint64_t i8;
>  } parent __attribute__ ((packed));
> } __attribute__ ((packed));
>
> The size is always 10 bytes, but in fact, when small inode is used, it
> should be 6 bytes. Then, in struct grub_xfs_inode, grub_xfs_dir_header
> cause subsequence fields to move.
>
> This patch revert the change, it should be ok now.
>
> --
> Bean
>

Hi,

This new patch avoids the warning message of xfs.c

-- 
Bean

------=_Part_30964_12449243.1217154068239
Content-Type: text/x-diff; name=xfs.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fj5hzoyk1
Content-Disposition: attachment; filename=xfs.diff

ZGlmZiAtLWdpdCBhL2ZzL3hmcy5jIGIvZnMveGZzLmMKaW5kZXggN2RhM2U0MC4uNzJkNmE1ZiAx
MDA2NDQKLS0tIGEvZnMveGZzLmMKKysrIGIvZnMveGZzLmMKQEAgLTU2LDcgKzU2LDcgQEAgc3Ry
dWN0IGdydWJfeGZzX3NibG9jawogc3RydWN0IGdydWJfeGZzX2Rpcl9oZWFkZXIKIHsKICAgZ3J1
Yl91aW50OF90IGNvdW50OwotICBncnViX3VpbnQ4X3QgaThjb3VudDsKKyAgZ3J1Yl91aW50OF90
IHNtYWxsbm87CiAgIHVuaW9uCiAgIHsKICAgICBncnViX3VpbnQzMl90IGk0OwpAQCAtNDIzLDcg
KzQyMyw3IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAog
ICAgIGNhc2UgWEZTX0lOT0RFX0ZPUk1BVF9JTk86CiAgICAgICB7CiAJc3RydWN0IGdydWJfeGZz
X2Rpcl9lbnRyeSAqZGUgPSAmZGlyby0+aW5vZGUuZGF0YS5kaXIuZGlyZW50cnlbMF07Ci0JaW50
IHNtYWxsaW5vID0gIWRpcm8tPmlub2RlLmRhdGEuZGlyLmRpcmhlYWQuaThjb3VudDsKKwlpbnQg
c21hbGxpbm8gPSAhZGlyby0+aW5vZGUuZGF0YS5kaXIuZGlyaGVhZC5zbWFsbG5vOwogCWludCBp
OwogCWdydWJfdWludDY0X3QgcGFyZW50OwogCkBAIC00MzMsMTIgKzQzMywxMiBAQCBncnViX3hm
c19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAkgIHsKIAkgICAgcGFyZW50
ID0gZ3J1Yl9iZV90b19jcHUzMiAoZGlyby0+aW5vZGUuZGF0YS5kaXIuZGlyaGVhZC5wYXJlbnQu
aTQpOwogCSAgICBwYXJlbnQgPSBncnViX2NwdV90b19iZTY0IChwYXJlbnQpOworICAgICAgICAg
ICAgLyogVGhlIGhlYWRlciBpcyBhIGJpdCBzbWFsbGVyIHRoYW4gdXN1YWwuICAqLworCSAgICBk
ZSA9IChzdHJ1Y3QgZ3J1Yl94ZnNfZGlyX2VudHJ5ICopICgoY2hhciAqKSBkZSAtIDQpOwogCSAg
fQogCWVsc2UKIAkgIHsKLQkgICAgcGFyZW50ID0gZGlyby0+aW5vZGUuZGF0YS5kaXIuZGlyaGVh
ZC5wYXJlbnQuaTg7Ci0JICAgIC8qIFRoZSBoZWFkZXIgaXMgYSBiaXQgYmlnZ2VyIHRoYW4gdXN1
YWwuICAqLwotCSAgICBkZSA9IChzdHJ1Y3QgZ3J1Yl94ZnNfZGlyX2VudHJ5ICopICgoY2hhciAq
KSBkZSArIDQpOworCSAgICBwYXJlbnQgPSAqKGdydWJfdWludDY0X3QgKikgJmRpcm8tPmlub2Rl
LmRhdGEuZGlyLmRpcmhlYWQucGFyZW50Lmk4OwogCSAgfQogCiAJLyogU3ludGhlc2l6ZSB0aGUg
ZGlyZW50cmllcyBmb3IgYC4nIGFuZCBgLi4nLiAgKi8KQEAgLTQ0OCw3ICs0NDgsNyBAQCBncnVi
X3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAlpZiAoY2FsbF9ob29r
IChwYXJlbnQsICIuLiIpKQogCSAgcmV0dXJuIDE7CiAKLQlmb3IgKGkgPSAwOyBpIDwgZGlyby0+
aW5vZGUuZGF0YS5kaXIuZGlyaGVhZC5jb3VudDsgaSsrKQorICAgICAgICBmb3IgKGkgPSAwOyBp
IDwgZGlyby0+aW5vZGUuZGF0YS5kaXIuZGlyaGVhZC5jb3VudDsgaSsrKQogCSAgewogCSAgICBn
cnViX3VpbnQ2NF90IGlubzsKIAkgICAgdm9pZCAqaW5vcG9zID0gKCgoY2hhciAqKSBkZSkK
------=_Part_30964_12449243.1217154068239--


