Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOxow-00065Y-Rj
	for mharc-grub-devel@gnu.org; Fri, 01 Aug 2008 12:49:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOxov-00063M-05
	for grub-devel@gnu.org; Fri, 01 Aug 2008 12:49:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOxot-00061O-6k
	for grub-devel@gnu.org; Fri, 01 Aug 2008 12:49:36 -0400
Received: from [199.232.76.173] (port=41325 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOxos-000612-Q4
	for grub-devel@gnu.org; Fri, 01 Aug 2008 12:49:34 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:31244)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KOxor-00073p-T9
	for grub-devel@gnu.org; Fri, 01 Aug 2008 12:49:34 -0400
Received: by ti-out-0910.google.com with SMTP id u5so276428tia.10
	for <grub-devel@gnu.org>; Fri, 01 Aug 2008 09:49:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=vqDA8knfBYztkxaeQL42fmWunr5GmFh41XyU6O9S/78=;
	b=PGcknHGmHFuMuCZQv2p8098G4vk/KpqOPBTqrWE0K5XlvdkE3VwbBUyoUI/2ziJYk6
	uj6R36mvS8iayvzrWWHC5Bkort0xXXIhIRED8MA1J/j87Itk32ZN1IFPudnhwNYkhftY
	t0habqWJbwgvWXz5slxIvKZ3flxGgwLlQ/TLc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=n0DzJtrAKqG+3VPFdOVj5UTJdMAgOaWniPc2Gps9+YGVk07IzwcFrILkWMGFmTFAgG
	kJ5n1Bw/jRyGgOUl8WOevTn8KDTdT5JgQw0iDFWoDS9IYevU8Cgo2ke7itjLqUgHn3rL
	SCBjpnWGET3uhPhjcJFOXMch5TqWf0+yLmdOg=
Received: by 10.110.15.19 with SMTP id 19mr8679333tio.42.1217609370773;
	Fri, 01 Aug 2008 09:49:30 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 1 Aug 2008 09:49:30 -0700 (PDT)
Message-ID: <ca0f59980808010949w1dd071d8i73c853e0ef6a4fe4@mail.gmail.com>
Date: Sat, 2 Aug 2008 00:49:30 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <g6tios$aa7$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_22801_26541432.1217609370625"
References: <g6tios$aa7$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: two bugs in configfile parser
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
X-List-Received-Date: Fri, 01 Aug 2008 16:49:37 -0000

------=_Part_22801_26541432.1217609370625
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Fri, Aug 1, 2008 at 7:44 AM, Patrick Georgi <patrick@georgi-clan.de> wrote:
> Hi,
>
> given the following grub.cfg (simplified test case):
>
> menuentry "test" {
> if test "a" = "a" ; then
>  echo foo
> fi
> }
>
> I have some issues. To reproduce, load grub with that file, enter the editor
> on the menu item, run it with ctrl-x.
> Two things can happen (I have some local patches which lead to one happening
> slightly more often than the other, so it seems to be quite sensitive to
> $whatever):
>
>  1. it crashes on malloc magic problems. It seems to be related to the
> leading spaces on "echo foo". If I remove them, it works. I guess, they're
> skipped at some place, and after that, the string should be grub_free()d.
> grub's mm doesn't support that.
>
>  2. it corrupts the text once it finishes. After removing the leading
> spaces, it runs correctly and returns to the editor. Unfortunately, starting
> with "  echo foo", the text is corrupted. Another run (with all those
> garbage strings) ends in malloc magic error.
>
> That code runs fine if executed directly from the menu.

Hi,

Ok, I've found the bug. In editor_getline (normal/menu_entry.c), it
should return a string allocated with grub_strdup, instead of the
original one, as the result will be release in the lexer once it's
done.


-- 
Bean

------=_Part_22801_26541432.1217609370625
Content-Type: text/x-diff; name=getline.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fjd126ab0
Content-Disposition: attachment; filename=getline.diff

ZGlmZiAtLWdpdCBhL25vcm1hbC9tZW51X2VudHJ5LmMgYi9ub3JtYWwvbWVudV9lbnRyeS5jCmlu
ZGV4IDVmYWVlZjAuLjhhMTA2ZjIgMTAwNjQ0Ci0tLSBhL25vcm1hbC9tZW51X2VudHJ5LmMKKysr
IGIvbm9ybWFsL21lbnVfZW50cnkuYwpAQCAtOTk2LDcgKzk5Niw3IEBAIHJ1biAoc3RydWN0IHNj
cmVlbiAqc2NyZWVuKQogICAgICAgbGluZXAtPmxlbiA9IHAgLSBsaW5lcC0+YnVmOwogICAgICAg
Zm9yIChwID0gbGluZXAtPmJ1ZjsgZ3J1Yl9pc3NwYWNlICgqcCk7IHArKykKIAk7Ci0gICAgICAq
bGluZSA9IHA7CisgICAgICAqbGluZSA9IGdydWJfc3RyZHVwIChwKTsKICAgICAgIGN1cnJsaW5l
Kys7CiAgICAgICByZXR1cm4gMDsKICAgICB9Cg==
------=_Part_22801_26541432.1217609370625--


