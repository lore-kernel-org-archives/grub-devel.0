Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WRrdW-0005XE-So
	for mharc-grub-devel@gnu.org; Sun, 23 Mar 2014 19:17:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55812)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <piotras@gmail.com>) id 1WRrdT-0005R5-9j
	for grub-devel@gnu.org; Sun, 23 Mar 2014 19:17:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <piotras@gmail.com>) id 1WRrdR-0000qL-Jq
	for grub-devel@gnu.org; Sun, 23 Mar 2014 19:16:59 -0400
Received: from mail-ie0-x229.google.com ([2607:f8b0:4001:c03::229]:42278)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <piotras@gmail.com>) id 1WRrdR-0000qE-DU
	for grub-devel@gnu.org; Sun, 23 Mar 2014 19:16:57 -0400
Received: by mail-ie0-f169.google.com with SMTP id to1so4700943ieb.14
	for <grub-devel@gnu.org>; Sun, 23 Mar 2014 16:16:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=IbF5Z4XhGzlZ4RvaUuSUKO92NtxvkGUfOShC6bmi9yw=;
	b=nxFr0sYxGU3kljawKJWBbKPK/pMQgHqDe/YeV/AvBoG4xxt8BqbNMZxMr4DOjdLN/W
	r+QMTb1kOGgYYu/ZaeKkMWYEwkrDX+bdKiTUUsNXtyInqdt65CI13rUv4DXloydOnH2S
	F2BJ4duaUkiJOoljPnwJtxuGMDiQDp+6wtJvEZ8Pi+2y5ix0gGVsF+CJrDJwAQtwibd9
	NEmkpRYauWonmBLR0LInCZ9+IPG3aIJzGu6L/X84aZxQgZopotkR+QnbndWOC239AHGs
	zaKcp3WhvQVqKKVdtdsEL60Y9obiIoadzwfEty1ShgwZNQirWgv32BhFhJsANgW2YxLF
	yJCw==
MIME-Version: 1.0
X-Received: by 10.43.127.200 with SMTP id hb8mr24513icc.80.1395616616603; Sun,
	23 Mar 2014 16:16:56 -0700 (PDT)
Received: by 10.64.35.33 with HTTP; Sun, 23 Mar 2014 16:16:56 -0700 (PDT)
In-Reply-To: <CAFzhf4rLWN7ZmY-tDaPScv+y=jeeDSZZc6zfEn9JufSQN5-ezA@mail.gmail.com>
References: <1395094513-29201-1-git-send-email-piotras@gmail.com>
	<532F3150.8020302@gmail.com>
	<CAFzhf4rLWN7ZmY-tDaPScv+y=jeeDSZZc6zfEn9JufSQN5-ezA@mail.gmail.com>
Date: Sun, 23 Mar 2014 23:16:56 +0000
Message-ID: <CAFzhf4o68a2oT4bRaAUH=baJ=wUZT66Bh=5ytEx5t4AhrB=raQ@mail.gmail.com>
Subject: Fwd: [PATCH] Unable to boot very old Linux kernels
From: Piotras <piotras@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001a11c214deacfdfa04f54e505f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::229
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
X-List-Received-Date: Sun, 23 Mar 2014 23:17:01 -0000

--001a11c214deacfdfa04f54e505f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Scratch that.

With GRUB_RELOCATOR_PREFERENCE_HIGH, Global Descriptor Table is
located just before 0xa0000 like we want. I'll test it on live machine
before sending updated patch.


Sorry for confusion,

Piotr

---------- Forwarded message ----------
From: Piotras <piotras@gmail.com>
Date: Sun, Mar 23, 2014 at 10:50 PM
Subject: Re: [PATCH] Unable to boot very old Linux kernels
To: The development of GNU GRUB <grub-devel@gnu.org>


Hi,

Tested suggested parameters under Qemu, so calling
grub_relocator_alloc_chunk_align with following:
  max_addr =3D (0xa0000 - RELOCATOR_SIZEOF (32)) + 1
  preference =3D GRUB_RELOCATOR_PREFERENCE_LOW

This fails to allocate from low memory and falls back to top of
physical memory, ignoring preference. Relevant part of debug log for
relocator (full log included as attachment):
  lib/relocator.c:434: trying to allocate in 0x1000-0x9ff31 aligned
0x10 size 0xd0
  lib/relocator.c:1411: Adjusted limits from 1000-9ff31 to 0-100000
  lib/relocator.c:434: trying to allocate in 0x0-0x100000 aligned 0x10 size=
 0xd0
  lib/relocator.c:434: trying to allocate in 0x2a9000-0xffffffff
aligned 0x1 size 0xd0
  lib/relocator.c:1186: allocated: 0x3fff7c20+0xd0

See malloc_in_range calls in grub_relocator_alloc_chunk_align to see
why preference is ignored after first failure. Looking at
malloc_in_range, I don't see any events to explain why allocation in
range 0x1000..0x9ff31 fails. I can try to debug this later this week.


Regards,

Piotr


My code for reference:

diff --git a/grub-core/lib/i386/relocator.c b/grub-core/lib/i386/relocator.=
c
index d2a1b27..e9ab529 100644
--- a/grub-core/lib/i386/relocator.c
+++ b/grub-core/lib/i386/relocator.c
@@ -82,9 +82,9 @@ grub_relocator32_boot (struct grub_relocator *rel,
   grub_relocator_chunk_t ch;

   err =3D grub_relocator_alloc_chunk_align (rel, &ch, 0,
-                                         (0xffffffff - RELOCATOR_SIZEOF (3=
2))
+                                         (0xa0000 - RELOCATOR_SIZEOF (32))
                                          + 1, RELOCATOR_SIZEOF (32), 16,
-                                         GRUB_RELOCATOR_PREFERENCE_NONE,
+                                         GRUB_RELOCATOR_PREFERENCE_LOW,
                                          avoid_efi_bootservices);
   if (err)
     return err;

On Sun, Mar 23, 2014 at 7:09 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 17.03.2014 23:15, Piotr Krysiuk wrote:
>> Hi,
>>
>> I occasionally need to boot a very old Linux kernel.
>>
>> This works fine with old versions of GRUB, from before relocator was
>> introduced. However the kernel cannot be started by recent versions
>> of GRUB - machine simply restarts as soon as GRUB passes control to
>> Linux. As mentioned above this affects very old Linux only, so very
>> few users (if any) would care. But as I have a patch, here it is.
>>
>> I tracked the issues to code initializing BSS that is used by old
>> Linux kernels. See code following "Clear BSS" on
>> https://git.kernel.org/cgit/linux/kernel/git/stable/linux-stable.git/tre=
e/arch/x86_64/boot/compressed/head.S?h=3Dlinux-2.6.17.y#n57
>>
>> AFAIK old Linux kernels do not provide information allowing boot
>> loader to determine end of BSS. As the consequence, current GRUB
>> may place GPT in the area overlapping with BSS sections of old
>> Linux kernels. The location of GPT was changed at the same time
>> when relocator was added, introducing regression.
>>
> Top of memory doesn't sound like a right place. Could you try with
>
>>    err =3D grub_relocator_alloc_chunk_align (rel, &ch, 0,
>>                                         (0xa0000 - RELOCATOR_SIZEOF (32)=
), ...
> This will put GDT in low memory
>
>> In order to improve compatibility with these old kernels, we could
>> switch back to old strategy and simply place GPT close to end of
>> physical memory.
>>
>> Best regards,
>>
>> Piotr Krysiuk
>> ---
>>  ChangeLog                      |    5 +++++
>>  grub-core/lib/i386/relocator.c |    2 +-
>>  2 files changed, 6 insertions(+), 1 deletion(-)
>>
>> diff --git a/ChangeLog b/ChangeLog
>> index 770269c..5a91e5e 100644
>> --- a/ChangeLog
>> +++ b/ChangeLog
>> @@ -1,3 +1,8 @@
>> +2014-03-17  Piotr Krysiuk  <piotras@gmail.com>
>> +
>> +     * grub-core/lib/i386/relocator.c: Moved GDT to end of physical mem=
ory
>> +     to avoid collision with old Linux BSS.
>> +
>>  2014-02-28  Vladimir Serbinenko  <phcoder@gmail.com>
>>
>>       * include/grub/i386/openbsd_bootarg.h: Add addr and frequency fiel=
ds.
>> diff --git a/grub-core/lib/i386/relocator.c b/grub-core/lib/i386/relocat=
or.c
>> index d2a1b27..523f669 100644
>> --- a/grub-core/lib/i386/relocator.c
>> +++ b/grub-core/lib/i386/relocator.c
>> @@ -84,7 +84,7 @@ grub_relocator32_boot (struct grub_relocator *rel,
>>    err =3D grub_relocator_alloc_chunk_align (rel, &ch, 0,
>>                                         (0xffffffff - RELOCATOR_SIZEOF (=
32))
>>                                         + 1, RELOCATOR_SIZEOF (32), 16,
>> -                                       GRUB_RELOCATOR_PREFERENCE_NONE,
>> +                                       GRUB_RELOCATOR_PREFERENCE_HIGH,
>>                                         avoid_efi_bootservices);
>>    if (err)
>>      return err;
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c214deacfdfa04f54e505f
Content-Type: text/x-log; charset=US-ASCII; name="relocator.log"
Content-Disposition: attachment; filename="relocator.log"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ht4x59hx1

G1tIG1tKG1sxOzFIc2NyaXB0L2xleGVyLmM6MzIxOiB0b2tlbiAyNTkgdGV4dCBbCl0Kc2NyaXB0
L2xleGVyLmM6MzIxOiB0b2tlbiAwIHRleHQgW10Kc2NyaXB0L2xleGVyLmM6MzIxOiB0b2tlbiAy
ODggdGV4dCBbbGludXhdCnNjcmlwdC9sZXhlci5jOjMyMTogdG9rZW4gMjg5IHRleHQgWyhoZDAp
L3ZtbGludXpdCnNjcmlwdC9sZXhlci5jOjMyMTogdG9rZW4gMjU5IHRleHQgWwpdCnNjcmlwdC9s
ZXhlci5jOjMyMTogdG9rZW4gMCB0ZXh0IFtdCmxpYi9yZWxvY2F0b3IuYzoxMTU6IHJlbG9jYXRv
cnNfc2l6ZT03CmxpYi9yZWxvY2F0b3IuYzoxMjM5OiBtaW5fYWRkciA9IDB4MCwgbWF4X2FkZHIg
PSAweGZmZmZmZmZmLCB0YXJnZXQgPSAweDEwMDAwMApsaWIvcmVsb2NhdG9yLmM6NDM0OiB0cnlp
bmcgdG8gYWxsb2NhdGUgaW4gMHgxMDAwMDAtMHhmZmZmZmZmZiBhbGlnbmVkIDB4MSBzaXplIDB4
MWE5MDAwCmxpYi9yZWxvY2F0b3IuYzoxMTg2OiBhbGxvY2F0ZWQ6IDB4MTAwMDAwKzB4MWE5MDAw
CmxpYi9yZWxvY2F0b3IuYzoxMjc1OiBhbGxvY2F0ZWQgMHgxMDAwMDAvMHgxMDAwMDAKbGliL3Jl
bG9jYXRvci5jOjEyOTM6IHJlbG9jYXRvcnNfc2l6ZT03CmxpYi9yZWxvY2F0b3IuYzoxMzAxOiBy
ZWxvY2F0b3JzX3NpemU9NwpsaWIvcmVsb2NhdG9yLmM6MTMwODogY3VyID0gMHgzZmY3MjVjMCwg
bmV4dCA9IDB4MApsb2FkZXIvaTM4Ni9saW51eC5jOjI1NDogcHJvdF9tb2RlX21lbSA9IDB4MTAw
MDAwLCBwcm90X21vZGVfdGFyZ2V0ID0gMTAwMDAwLCBwcm90X3NpemUgPSAxYTkwMDAKbG9hZGVy
L2kzODYvbGludXguYzo4Nzg6IGJ6SW1hZ2UsIHNldHVwPTB4MWMwMCwgc2l6ZT0weDFhODYxNQpz
Y3JpcHQvbGV4ZXIuYzozMjE6IHRva2VuIDI4OCB0ZXh0IFtpbml0cmRdCnNjcmlwdC9sZXhlci5j
OjMyMTogdG9rZW4gMjg5IHRleHQgWyhoZDApL2luaXRyZC5nel0Kc2NyaXB0L2xleGVyLmM6MzIx
OiB0b2tlbiAyNTkgdGV4dCBbCl0Kc2NyaXB0L2xleGVyLmM6MzIxOiB0b2tlbiAwIHRleHQgW10K
bGliL3JlbG9jYXRvci5jOjEzODU6IGNodW5rcyA9IDB4M2ZmNzI1YzAKbGliL3JlbG9jYXRvci5j
OjQzNDogdHJ5aW5nIHRvIGFsbG9jYXRlIGluIDB4NWZiMDAwLTB4MzdiNzUwMDAgYWxpZ25lZCAw
eDEwMDAgc2l6ZSAweDQ3YTQzMApsaWIvcmVsb2NhdG9yLmM6MTE4NjogYWxsb2NhdGVkOiAweDM3
NmZhMDAwKzB4NDdhNDMwCmxpYi9yZWxvY2F0b3IuYzoxMzk3OiBhbGxvY2F0ZWQgMHgzNzZmYTAw
MC8weDM3NmZhMDAwCmxpYi9yZWxvY2F0b3IuYzoxMzk4OiBjaHVua3MgPSAweDNmZjcyNWMwCmxv
YWRlci9pMzg2L2xpbnV4LmM6MTEyNDogSW5pdHJkLCBhZGRyPTB4MzdiNzUwMDAsIHNpemU9MHg0
N2E0MzAKc2NyaXB0L2xleGVyLmM6MzIxOiB0b2tlbiAyODggdGV4dCBbYm9vdF0Kc2NyaXB0L2xl
eGVyLmM6MzIxOiB0b2tlbiAyNTkgdGV4dCBbCl0Kc2NyaXB0L2xleGVyLmM6MzIxOiB0b2tlbiAw
IHRleHQgW10KbG9hZGVyL2kzODYvbGludXguYzo1NzA6IHJlYWxfc2l6ZSA9IDQwMDAsIG1tYXBf
c2l6ZSA9IDIwMDAKbG9hZGVyL2kzODYvbGludXguYzo0MjQ6IGFkZHIgPSAxMDAwMCwgc2l6ZSA9
IDgwMDAwLCBuZWVkX3NpemUgPSA0MDAwCmxvYWRlci9pMzg2L2xpbnV4LmM6NTgyOiByZWFsX21v
ZGVfdGFyZ2V0ID0gOGMwMDAsIHJlYWxfc2l6ZSA9IDQwMDAsIGVmaV9tbWFwX3NpemUgPSAwCmxp
Yi9yZWxvY2F0b3IuYzoxMjM5OiBtaW5fYWRkciA9IDB4MCwgbWF4X2FkZHIgPSAweDEwMDAwMCwg
dGFyZ2V0ID0gMHg4YzAwMApsaWIvcmVsb2NhdG9yLmM6NDM0OiB0cnlpbmcgdG8gYWxsb2NhdGUg
aW4gMHgyYTkwMDAtMHhmZmZmZmZmZiBhbGlnbmVkIDB4MSBzaXplIDB4NDAwMApsaWIvcmVsb2Nh
dG9yLmM6MTE4NjogYWxsb2NhdGVkOiAweDNmODU1OWMwKzB4NDAwMApsaWIvcmVsb2NhdG9yLmM6
MTI3NTogYWxsb2NhdGVkIDB4M2Y4NTU5YzAvMHg4YzAwMApsaWIvcmVsb2NhdG9yLmM6MTI5Mzog
cmVsb2NhdG9yc19zaXplPTcKbGliL3JlbG9jYXRvci5jOjEzMDE6IHJlbG9jYXRvcnNfc2l6ZT0y
OQpsaWIvcmVsb2NhdG9yLmM6MTMwODogY3VyID0gMHgzZmY3MmFmMCwgbmV4dCA9IDB4M2ZmNzI3
MDAKbG9hZGVyL2kzODYvbGludXguYzo1OTk6IHJlYWxfbW9kZV9tZW0gPSAweDNmODU1OWMwCmxv
YWRlci9pMzg2L2xpbnV4LmM6NjA5OiBjb2RlMzJfc3RhcnQgPSAxMDAwMDAKbGliL3JlbG9jYXRv
ci5jOjEzODU6IGNodW5rcyA9IDB4M2ZmNzJhZjAKbGliL3JlbG9jYXRvci5jOjQzNDogdHJ5aW5n
IHRvIGFsbG9jYXRlIGluIDB4MTAwMC0weDlmZjMxIGFsaWduZWQgMHgxMCBzaXplIDB4ZDAKbGli
L3JlbG9jYXRvci5jOjE0MTE6IEFkanVzdGVkIGxpbWl0cyBmcm9tIDEwMDAtOWZmMzEgdG8gMC0x
MDAwMDAKbGliL3JlbG9jYXRvci5jOjQzNDogdHJ5aW5nIHRvIGFsbG9jYXRlIGluIDB4MC0weDEw
MDAwMCBhbGlnbmVkIDB4MTAgc2l6ZSAweGQwCmxpYi9yZWxvY2F0b3IuYzo0MzQ6IHRyeWluZyB0
byBhbGxvY2F0ZSBpbiAweDJhOTAwMC0weGZmZmZmZmZmIGFsaWduZWQgMHgxIHNpemUgMHhkMAps
aWIvcmVsb2NhdG9yLmM6MTE4NjogYWxsb2NhdGVkOiAweDNmZmY3YzIwKzB4ZDAKbGliL3JlbG9j
YXRvci5jOjE0NjY6IHJlbG9jYXRvcnNfc2l6ZT0yOQpsaWIvcmVsb2NhdG9yLmM6MTQ3NDogcmVs
b2NhdG9yc19zaXplPTUxCmxpYi9yZWxvY2F0b3IuYzoxNDgwOiBjdXIgPSAweDNmZjY0NzUwLCBu
ZXh0ID0gMHgzZmY3MmFmMApncnViX3JlbG9jYXRvcjMyX2Jvb3Q6IGdydWJfcmVsb2NhdG9yX2Fs
bG9jX2NodW5rX2FsaWduKC4uLiwgR1JVQl9SRUxPQ0FUT1JfUFJFRkVSRU5DRV9MT1csLi4uKSBy
ZXR1cm5lZCAzZmZmN2MyMApsaWIvcmVsb2NhdG9yLmM6MTUyMTogUHJlcGFyaW5nIHJlbG9jcyAo
c2l6ZT01MSkKbGliL3JlbG9jYXRvci5jOjQzNDogdHJ5aW5nIHRvIGFsbG9jYXRlIGluIDB4MC0w
eGZmZmZmZmNkIGFsaWduZWQgMHgxIHNpemUgMHgzMwpsaWIvcmVsb2NhdG9yLmM6MTE4NjogYWxs
b2NhdGVkOiAweDJhOTAwMCsweDMzCmxpYi9yZWxvY2F0b3IuYzoxNTMzOiBSZWxvY3MgYWxsb2Nh
dGVkIGF0IDB4MmE5MDAwCmxpYi9yZWxvY2F0b3IuYzoxNTQ4OiBjaHVuayAweDNmZmY3YzIwLT4w
eDAsIDB4ZDAKbGliL3JlbG9jYXRvci5jOjE1NDg6IGNodW5rIDB4M2Y4NTU5YzAtPjB4OGMwMDAs
IDB4NDAwMApsaWIvcmVsb2NhdG9yLmM6MTU0ODogY2h1bmsgMHgzNzZmYTAwMC0+MHgzNzZmYTAw
MCwgMHg0N2E0MzAKbGliL3JlbG9jYXRvci5jOjE1NDg6IGNodW5rIDB4MTAwMDAwLT4weDEwMDAw
MCwgMHgxYTkwMDAKbGliL3JlbG9jYXRvci5jOjE1OTI6IHNvcnRlZCBjaHVuayAweDEwMDAwMC0+
MHgxMDAwMDAsIDB4MWE5MDAwCmxpYi9yZWxvY2F0b3IuYzoxNTkyOiBzb3J0ZWQgY2h1bmsgMHgz
NzZmYTAwMC0+MHgzNzZmYTAwMCwgMHg0N2E0MzAKbGliL3JlbG9jYXRvci5jOjE1OTI6IHNvcnRl
ZCBjaHVuayAweDNmODU1OWMwLT4weDhjMDAwLCAweDQwMDAKbGliL3JlbG9jYXRvci5jOjE1OTI6
IHNvcnRlZCBjaHVuayAweDNmZmY3YzIwLT4weDAsIDB4ZDAKCg==
--001a11c214deacfdfa04f54e505f--

