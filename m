Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LAfw4-0007ML-Dh
	for mharc-grub-devel@gnu.org; Thu, 11 Dec 2008 02:26:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LAfw2-0007Le-LJ
	for grub-devel@gnu.org; Thu, 11 Dec 2008 02:26:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LAfw0-0007LG-CS
	for grub-devel@gnu.org; Thu, 11 Dec 2008 02:26:09 -0500
Received: from [199.232.76.173] (port=47255 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LAfw0-0007LD-9I
	for grub-devel@gnu.org; Thu, 11 Dec 2008 02:26:08 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:55844)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@alex-smith.me.uk>) id 1LAfvz-0005UG-JB
	for grub-devel@gnu.org; Thu, 11 Dec 2008 02:26:08 -0500
Received: by bwz5 with SMTP id 5so1527941bwz.18
	for <grub-devel@gnu.org>; Wed, 10 Dec 2008 23:26:03 -0800 (PST)
Received: by 10.223.114.2 with SMTP id c2mr2315661faq.85.1228980361514;
	Wed, 10 Dec 2008 23:26:01 -0800 (PST)
Received: by 10.223.109.11 with HTTP; Wed, 10 Dec 2008 23:26:01 -0800 (PST)
Message-ID: <309a0db40812102326k6f4ecfb4n85a277b405b1b38c@mail.gmail.com>
Date: Thu, 11 Dec 2008 07:26:01 +0000
From: "Alex Smith" <alex@alex-smith.me.uk>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980812101937g16ef5452mf634d80af6fef2a2@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_28908_22533621.1228980361507"
References: <309a0db40812090823k182369c1m4957c32c1b23b231@mail.gmail.com>
	<ca0f59980812101937g16ef5452mf634d80af6fef2a2@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix for PXE module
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
X-List-Received-Date: Thu, 11 Dec 2008 07:26:10 -0000

------=_Part_28908_22533621.1228980361507
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Thu, Dec 11, 2008 at 3:37 AM, Bean <bean123ch@gmail.com> wrote:
> On Wed, Dec 10, 2008 at 12:23 AM, Alex Smith <alex@alex-smith.me.uk> wrote:
>> Hi,
>>
>> A while ago I submitted a bug to the GRUB bugtracker with a patch
>> attached to fix the PXE module
>> (https://savannah.gnu.org/bugs/index.php?24661). It doesn't seem to
>> have been noticed so I'm submitting it here too.
>>
>> The PXE TFTP API only allows one open connection at any one time. The
>> PXE module in GRUB2 has code to handle this in some places, but in
>> other places (grub_pxefs_open and grub_pxefs_close) it is not handled,
>> causing errors. For example, when I try to insert the multiboot module
>> from PXE, that wants to insert the _multiboot module, resulting in the
>> PXE call failing because 2 connections are being made.
>>
>> I've attached a patch which handles this properly in grub_pxefs_open()
>> and grub_pxefs_close(). With these changes made I can successfully
>> load GRUB2 from PXE, and boot a kernel.
>
> Hi,
>
> Thanks for the patch. It looks good to me, would you please add the
> changelog entry so that I can commit it to svn ?
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

I've attached an updated copy of the patch with a ChangeLog entry.

Thanks,
Alex

------=_Part_28908_22533621.1228980361507
Content-Type: application/octet-stream; name=grub2-r1933-pxe-fixup.patch
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fol35e8a0
Content-Disposition: attachment; filename=grub2-r1933-pxe-fixup.patch

SW5kZXg6IGZzL2kzODYvcGMvcHhlLmMKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0gZnMvaTM4Ni9wYy9weGUuYwko
cmV2aXNpb24gMTkzMykKKysrIGZzL2kzODYvcGMvcHhlLmMJKHdvcmtpbmcgY29weSkKQEAgLTEy
NSw2ICsxMjUsMTIgQEAKICAgc3RydWN0IGdydWJfcHhlX2RhdGEgKmRhdGE7CiAgIGdydWJfZmls
ZV90IGZpbGVfaW50LCBidWZpbzsKIAorICBpZiAoY3Vycl9maWxlICE9IDApCisgICAgeworICAg
ICAgZ3J1Yl9weGVfY2FsbCAoR1JVQl9QWEVOVl9URlRQX0NMT1NFLCAmYy5jMik7CisgICAgICBj
dXJyX2ZpbGUgPSAwOworICAgIH0KKwogICBjLmMxLnNlcnZlcl9pcCA9IGdydWJfcHhlX3NlcnZl
cl9pcDsKICAgYy5jMS5nYXRld2F5X2lwID0gZ3J1Yl9weGVfZ2F0ZXdheV9pcDsKICAgZ3J1Yl9z
dHJjcHkgKGMuYzEuZmlsZW5hbWUsIG5hbWUpOwpAQCAtMTkwLDcgKzE5Niw4IEBACiAgICAgewog
ICAgICAgc3RydWN0IGdydWJfcHhlbnZfdGZ0cF9vcGVuIG87CiAKLSAgICAgIGdydWJfcHhlX2Nh
bGwgKEdSVUJfUFhFTlZfVEZUUF9DTE9TRSwgJm8pOworICAgICAgaWYgKGN1cnJfZmlsZSAhPSAw
KQorICAgICAgICBncnViX3B4ZV9jYWxsIChHUlVCX1BYRU5WX1RGVFBfQ0xPU0UsICZvKTsKIAog
ICAgICAgby5zZXJ2ZXJfaXAgPSBncnViX3B4ZV9zZXJ2ZXJfaXA7CiAgICAgICBvLmdhdGV3YXlf
aXAgPSBncnViX3B4ZV9nYXRld2F5X2lwOwpAQCAtMjI3LDcgKzIzNCwxMiBAQAogewogICBzdHJ1
Y3QgZ3J1Yl9weGVudl90ZnRwX2Nsb3NlIGM7CiAKLSAgZ3J1Yl9weGVfY2FsbCAoR1JVQl9QWEVO
Vl9URlRQX0NMT1NFLCAmYyk7CisgIGlmIChjdXJyX2ZpbGUgPT0gZmlsZSkKKyAgICB7CisgICAg
ICBncnViX3B4ZV9jYWxsIChHUlVCX1BYRU5WX1RGVFBfQ0xPU0UsICZjKTsKKyAgICAgIGN1cnJf
ZmlsZSA9IDA7CisgICAgfQorCiAgIGdydWJfZnJlZSAoZmlsZS0+ZGF0YSk7CiAKICAgcmV0dXJu
IEdSVUJfRVJSX05PTkU7CkluZGV4OiBDaGFuZ2VMb2cKPT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0gQ2hhbmdlTG9n
CShyZXZpc2lvbiAxOTMzKQorKysgQ2hhbmdlTG9nCSh3b3JraW5nIGNvcHkpCkBAIC0xLDMgKzEs
OSBAQAorMjAwOC0xMi0xMSAgQWxleCBTbWl0aCAgPGFsZXhAYWxleC1zbWl0aC5tZS51az4KKwor
CSogZnMvaTM4Ni9wYy9weGUuYyAoZ3J1Yl9weGVmc19vcGVuKTogSGFuZGxlIHRoZSBvbmUgb3Bl
biBjb25uZWN0aW9uCisJYXQgYSB0aW1lIGxpbWl0IG9mIHRoZSBQWEUgVEZUUCBBUEkgY29ycmVj
dGx5LgorCShncnViX3B4ZWZzX2Nsb3NlKTogTGlrZXdpc2UuCisKIDIwMDgtMTEtMjkgIFJvYmVy
dCBNaWxsYW4gIDxybWhAYXliYWJ0dS5jb20+CiAKIAkqIGRpc2svYXRhLmMgKGdydWJfYXRhX3Bj
aWluaXQpOiBIYW5kbGUgZXJyb3JzIHJpc2VkIGJ5Cg==
------=_Part_28908_22533621.1228980361507--


