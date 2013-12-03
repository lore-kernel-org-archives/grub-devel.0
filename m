Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnnGI-0004JH-NP
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2013 05:31:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40941)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1VnnGA-0004ID-LX
	for grub-devel@gnu.org; Tue, 03 Dec 2013 05:31:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1VnnG5-0006sY-Fk
	for grub-devel@gnu.org; Tue, 03 Dec 2013 05:31:18 -0500
Received: from mail-bk0-f54.google.com ([209.85.214.54]:40014)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1VnnG5-0006sM-2g
	for grub-devel@gnu.org; Tue, 03 Dec 2013 05:31:13 -0500
Received: by mail-bk0-f54.google.com with SMTP id v16so5965912bkz.13
	for <grub-devel@gnu.org>; Tue, 03 Dec 2013 02:31:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:content-type;
	bh=Q8KEjmfsoIQBQE6jSPJ1nSgBj7sey03hAIP15WUco7c=;
	b=DRBQKvHJBVvPEHwjuyjKL5ccktCNGhDegzkkCvm94sfvay5nlKYIH8LuE3UIoxWUNb
	9IaigH/H9z7GjBvEPaSTGhq+N8gmdsBGB7ttaT/aKP8Fix+y2Lw+9WMlMFRDTpazhJO0
	FCx+gbZ1N5BR9+loeSUb7dUSZ6HgP2OOf10aYlsJcX0dOozl7ANl16IgZz2IRqw/xQ6x
	e+MW7IZAXjz4VL+oDTRDWJof+VsGFy3afR3uAMpjJWm0rglIQAvdHTrd96o8nzPEpbNi
	ul1hnfT/y5HslGW6nSE6Q5/2UlAVr380XmWdQ41OZo2ZeM2D8zjsU5v2Ggh9AmrZlndo
	K8/w==
X-Gm-Message-State: ALoCoQlu2NkBAy+1f/iScXOiAlONpxPuLnFOflTzH1Lw+T/Kb57dFC8xkNKY7riipcH1aRMGaw4p
X-Received: by 10.204.122.1 with SMTP id j1mr1762825bkr.57.1386066671902;
	Tue, 03 Dec 2013 02:31:11 -0800 (PST)
Received: from [192.168.1.26] (ip-73-126.sn2.eutelia.it. [83.211.73.126])
	by mx.google.com with ESMTPSA id o5sm25645586bkz.4.2013.12.03.02.31.10
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 03 Dec 2013 02:31:11 -0800 (PST)
Message-ID: <529DB2F1.4080509@m2r.biz>
Date: Tue, 03 Dec 2013 11:31:13 +0100
From: Fabio Fantoni <fabio.fantoni@m2r.biz>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.1
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<20131110084753.540b0107@opensuse.site>	<alpine.DEB.2.00.1311131848160.27356@procyon.dur.ac.uk>	<5283DD8F.5080103@gmail.com>	<alpine.DEB.2.00.1311141213350.11266@procyon.dur.ac.uk>	<alpine.DEB.2.00.1311141657530.28334@procyon.dur.ac.uk>	<52850918.1040406@gmail.com>	<alpine.DEB.2.00.1311141835430.28334@procyon.dur.ac.uk>	<52851D28.1090905@gmail.com>	<52851D77.6060203@gmail.com>	<alpine.DEB.2.00.1311142058000.23922@procyon.dur.ac.uk>	<5285440B.2040301@gmail.com>	<5293733B.3090604@m2r.biz>	<alpine.DEB.2.00.1311251913210.16022@procyon.dur.ac.uk>	<5294E157.90708@m2r.biz>	<20131126221221.3fe316e3@opensuse.site>	<5295D867.9050306@m2r.biz>	<5295DCA0.2010805@gmail.com>	<529616EA.4000504@m2r.biz>	<529617B7.2020507@gmail.com>	<52961CD5.1040009@m2r.biz>
	<20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz> <52987A43.9070806@m2r.biz>
	<52987D7F.3050006@gmail.com> <52988F86.6050008@m2r.biz>
In-Reply-To: <52988F86.6050008@m2r.biz>
Content-Type: multipart/mixed; boundary="------------060303010209090302010306"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.54
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel <xen-devel@lists.xensource.com>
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
X-List-Received-Date: Tue, 03 Dec 2013 10:31:24 -0000

This is a multi-part message in MIME format.
--------------060303010209090302010306
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Il 29/11/2013 13:58, Fabio Fantoni ha scritto:
> Il 29/11/2013 12:41, Vladimir 'φ-coder/phcoder' Serbinenko ha scritto:
>> On 29.11.2013 12:28, Fabio Fantoni wrote:
>>> Il 28/11/2013 15:17, Fabio Fantoni ha scritto:
>>>> Il 28/11/2013 15:05, Vladimir 'φ-coder/phcoder' Serbinenko ha scritto:
>>>>> On 28.11.2013 14:07, Fabio Fantoni wrote:
>>>>>> Il 27/11/2013 18:35, Andrey Borzenkov ha scritto:
>>>>>>> В Wed, 27 Nov 2013 17:24:53 +0100
>>>>>>> Fabio Fantoni <fabio.fantoni@m2r.biz> пишет:
>>>>>>>
>>>>>>>> Il 27/11/2013 17:03, Vladimir 'φ-coder/phcoder' Serbinenko ha
>>>>>>>> scritto:
>>>>>>>>> On 27.11.2013 16:59, Fabio Fantoni wrote:
>>>>>>>>>> Il 27/11/2013 12:50, Vladimir 'φ-coder/phcoder' Serbinenko ha
>>>>>>>>>> scritto:
>>>>>>>>>>> That pretty much explains what happened: you don't have any
>>>>>>>>>>> /boot/grub2/grub.cfg and when looking for 
>>>>>>>>>>> /boot/grub/grub.cfg GRUB
>>>>>>>>>>> found
>>>>>>>>>>> its own memdisk and fell into recursion. I'm not sure what 
>>>>>>>>>>> should
>>>>>>>>>>> be the
>>>>>>>>>>> proper way to solve this recursion.
>>>>>>> Yes, it was a bit naive on my side. Recursion in principle can be
>>>>>>> stopped by using global variable, but search is limited to the 
>>>>>>> first
>>>>>>> match only anyway, so I guess it is not worth it.
>>>>>>>
>>>>>>>>>> Anyone know how to exclude memdisk from the search please?
>>>>>>> Please look in grub2 sources at docs/osdetect.cfg. It implements
>>>>>>> advanced run-time detection of possible bootable files from
>>>>>>> various operating systems. It boils down to loop across all 
>>>>>>> devices,
>>>>>>> and of course you can either limit device names (like looking 
>>>>>>> for hd*
>>>>>>> only) or explicitly exclude known ones (like memdisk).
>>>>>>>
>>>>>>>> Is it possible to specify a different default grub.cfg path
>>>>>>>> (different
>>>>>>>> from all other distributions) changing this command:
>>>>>>>> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -o 
>>>>>>>> pvgrub2.xen -O
>>>>>>>> x86_64-xen -d grub-core/ boot/grub/grub.cfg
>>>>>>>> Is it hardcoded as /boot/grub/grub.cfg for grub memdisk or can be
>>>>>>>> set?
>>>>>>>>
>>>>>>> Not really. Currently the situation is
>>>>>>>
>>>>>>> - grub-mkstandalone hardcodes $prefix as (memdisk)/boot/grub
>>>>>>> - after launch grub unconditionally starts "normal" module if at 
>>>>>>> all
>>>>>>>      possible
>>>>>>> - normal module always tries to load and execute $prefix/grub.cfg
>>>>>>> if no
>>>>>>>      explicit configuration file name is given as argument
>>>>>>>
>>>>>>> But I think that using osdetect.cfg or something based on this idea
>>>>>>> won't require changing defaults at all.
>>>>>> Thanks for your reply.
>>>>>>
>>>>>> I did this script that is working about finding and include the
>>>>>> grub.cfg
>>>>>> of pv domUs with many cases:
>>>>>>
>>>>>> cat > boot/grub/grub.cfg <<EOF
>>>>>> insmod lvm
>>>>>> insmod ext2
>>>>>> insmod part_msdos
>>>>>> insmod part_gpt
>>>>>> insmod btrfs
>>>>>>
>>>>>> insmod regexp
>>>>>> for dev in (*); do
>>>>>>       # $device: parenthesis removed from $dev
>>>>>>       regexp -s device '\((.*)\)' $dev
>>>>>>       set root=$device
>>>>>>       for file in /boot/vmlinuz-* /boot/linux-*; do
>>>>>>           if test -f $file; then
>>>>>>               set saved_root=$root
>>>>>>           fi
>>>>>>       done
>>>>>> done
>>>>>> set root=$saved_root
>>>>>>
>>>>>> if test -f /boot/grub2/grub.cfg ; then
>>>>>>       configfile /boot/grub2/grub.cfg
>>>>>> elif test -f /boot/grub/grub.cfg ; then
>>>>>>       configfile /boot/grub/grub.cfg
>>>>>> fi
>>>>>> EOF
>>>>>>
>>>>>> @xen developer: Are there other modules to insert for other 
>>>>>> partitions
>>>>>> or file systems, other grub cfg path for other distributions or 
>>>>>> other
>>>>>> kernel type to search that support xen pv domUs?
>>>>>> I think is good do and post complete pvgrub2 cfg that support all pv
>>>>>> domUs.
>>>>>>
>>>>>> @xen and grub developer: I'm still unable to boot any entry of 
>>>>>> Sid pv
>>>>>> domU using official kernel:
>>>>>> xl -vvv create -c /etc/xen/sid.cfg
>>>>>> ...
>>>>>> Caricamento Linux 3.11-1-amd64...
>>>>>> Caricamento ramdisk iniziale...
>>>>>> xc: debug: hypercall buffer: total allocations:247 total 
>>>>>> releases:247
>>>>>> xc: debug: hypercall buffer: current allocations:0 maximum
>>>>>> allocations:4
>>>>>> xc: debug: hypercall buffer: cache current size:4
>>>>>> xc: debug: hypercall buffer: cache hits:236 misses:4 toobig:7
>>>>>>
>>>>>> Any ideas?
>>>>>>
>>>>> Ah I forgot: you need to "insmod xzio" since debian ones are 
>>>>> compressed.
>>>>>> If you need more tests/informations tell me and I'll post them.
>>>>>>
>>>>>> Thanks for any reply.
>>>>>>
>>>> Thanks for reply, in the meantime I rebuilt updated grub2 from git
>>>> (commit    b67422d33de8eee83700db534a45b2ac5e5ed67a)  and there is a
>>>> regression from build of some days ago (I don't remember the exact
>>>> commit, probably was of 24 or 25 november).
>>>> Fails on script I posted on previous mail showing some errors:
>>>>> kern/dl.c:619: module name: test
>>>>> kern/dl.c:620: init function: 0x3f5abdd4
>>>>> error: two arguments expected.
>>>>> commands/wildcard.c:164: Regexp is ^vmlinuz-.*$
>>>>> commands/wildcard.c:164: Regexp is ^linux-.*$
>>>>> error: two arguments expected.
>>>>> commands/wildcard.c:164: Regexp is ^vmlinuz-.*$
>>>>> commands/wildcard.c:164: Regexp is ^linux-.*$
>>>>> error: two arguments expected.
>>>>> commands/wildcard.c:164: Regexp is ^vmlinuz-.*$
>>>>> commands/wildcard.c:164: Regexp is ^linux-.*$
>>>> Full log with debug on attachment.
>>>>
>>> I updated git to commit 69ca97c820a623f85baf2db1627e19bef9c24e44 and 
>>> the
>>> regression persist.
>>>
>>> About Sid boot adding "insmod xzio" not solve the problem.
>>> Can you give me details of your working cases?
>> Can you send me the exact kernel? My sid kernel work fine.
>

(Resent re-adding xen-devel and grub-devel)

I have updated Sid domU today before retry with pvgrub2.
Latest version of kernel and grub is installed, on attachment the 
grub.cfg of domU.
If domU's grub.cfg is ok, what is git commit and details of your pvgrub2 
build working?

My actual build is:
git clone git://git.sv.gnu.org/grub.git
./autogen.sh
./configure --target=x86_64 --with-platform=xen
make
mkdir -p boot/grub/
cat > boot/grub/grub.cfg <<EOF
insmod lvm
insmod ext2
insmod part_msdos
insmod part_gpt
insmod btrfs
insmod xzio

insmod regexp
for dev in (*); do
     # $device: parenthesis removed from $dev
     regexp -s device '\((.*)\)' $dev
     set root=$device
     for file in /boot/vmlinuz-* /boot/linux-*; do
         if test -f $file; then
             set saved_root=$root
         fi
     done
done
set root=$saved_root

if test -f /boot/grub2/grub.cfg ; then
     configfile /boot/grub2/grub.cfg
elif test -f /boot/grub/grub.cfg ; then
     configfile /boot/grub/grub.cfg
fi
EOF
./grub-mkstandalone --grub-mkimage=./grub-mkimage -o pvgrub2.xen -O 
x86_64-xen -d grub-core/ boot/grub/grub.cfg

And I use Wheezy (debian 7) as dom0 with xen-unstable from git.

If you need more tests/informations tell me and I'll post them.

Thanks for any reply.


--------------060303010209090302010306
Content-Type: text/plain; charset=windows-1252;
 name="grub.cfg"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="grub.cfg"

IwojIERPIE5PVCBFRElUIFRISVMgRklMRQojCiMgSXQgaXMgYXV0b21hdGljYWxseSBnZW5l
cmF0ZWQgYnkgZ3J1Yi1ta2NvbmZpZyB1c2luZyB0ZW1wbGF0ZXMKIyBmcm9tIC9ldGMvZ3J1
Yi5kIGFuZCBzZXR0aW5ncyBmcm9tIC9ldGMvZGVmYXVsdC9ncnViCiMKCiMjIyBCRUdJTiAv
ZXRjL2dydWIuZC8wMF9oZWFkZXIgIyMjCmlmIFsgLXMgJHByZWZpeC9ncnViZW52IF07IHRo
ZW4KICBzZXQgaGF2ZV9ncnViZW52PXRydWUKICBsb2FkX2VudgpmaQpzZXQgZGVmYXVsdD0i
MCIKCmlmIFsgeCIke2ZlYXR1cmVfbWVudWVudHJ5X2lkfSIgPSB4eSBdOyB0aGVuCiAgbWVu
dWVudHJ5X2lkX29wdGlvbj0iLS1pZCIKZWxzZQogIG1lbnVlbnRyeV9pZF9vcHRpb249IiIK
ZmkKCmV4cG9ydCBtZW51ZW50cnlfaWRfb3B0aW9uCgppZiBbICIke3ByZXZfc2F2ZWRfZW50
cnl9IiBdOyB0aGVuCiAgc2V0IHNhdmVkX2VudHJ5PSIke3ByZXZfc2F2ZWRfZW50cnl9Igog
IHNhdmVfZW52IHNhdmVkX2VudHJ5CiAgc2V0IHByZXZfc2F2ZWRfZW50cnk9CiAgc2F2ZV9l
bnYgcHJldl9zYXZlZF9lbnRyeQogIHNldCBib290X29uY2U9dHJ1ZQpmaQoKZnVuY3Rpb24g
c2F2ZWRlZmF1bHQgewogIGlmIFsgLXogIiR7Ym9vdF9vbmNlfSIgXTsgdGhlbgogICAgc2F2
ZWRfZW50cnk9IiR7Y2hvc2VufSIKICAgIHNhdmVfZW52IHNhdmVkX2VudHJ5CiAgZmkKfQpm
dW5jdGlvbiBsb2FkX3ZpZGVvIHsKICBpZiBbIHgkZmVhdHVyZV9hbGxfdmlkZW9fbW9kdWxl
ID0geHkgXTsgdGhlbgogICAgaW5zbW9kIGFsbF92aWRlbwogIGVsc2UKICAgIGluc21vZCBl
ZmlfZ29wCiAgICBpbnNtb2QgZWZpX3VnYQogICAgaW5zbW9kIGllZWUxMjc1X2ZiCiAgICBp
bnNtb2QgdmJlCiAgICBpbnNtb2QgdmdhCiAgICBpbnNtb2QgdmlkZW9fYm9jaHMKICAgIGlu
c21vZCB2aWRlb19jaXJydXMKICBmaQp9CgppZiBbIHgkZmVhdHVyZV9kZWZhdWx0X2ZvbnRf
cGF0aCA9IHh5IF0gOyB0aGVuCiAgIGZvbnQ9dW5pY29kZQplbHNlCmluc21vZCBwYXJ0X21z
ZG9zCmluc21vZCBleHQyCnNldCByb290PSdoZDAsbXNkb3MxJwppZiBbIHgkZmVhdHVyZV9w
bGF0Zm9ybV9zZWFyY2hfaGludCA9IHh5IF07IHRoZW4KICBzZWFyY2ggLS1uby1mbG9wcHkg
LS1mcy11dWlkIC0tc2V0PXJvb3QgLS1oaW50PSdoZDAsbXNkb3MxJyAgM2FiNTU5NjQtMDlk
MS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0CmVsc2UKICBzZWFyY2ggLS1uby1mbG9wcHkgLS1m
cy11dWlkIC0tc2V0PXJvb3QgM2FiNTU5NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0
CmZpCiAgICBmb250PSIvdXNyL3NoYXJlL2dydWIvdW5pY29kZS5wZjIiCmZpCgppZiBsb2Fk
Zm9udCAkZm9udCA7IHRoZW4KICBzZXQgZ2Z4bW9kZT1hdXRvCiAgbG9hZF92aWRlbwogIGlu
c21vZCBnZnh0ZXJtCiAgc2V0IGxvY2FsZV9kaXI9JHByZWZpeC9sb2NhbGUKICBzZXQgbGFu
Zz1pdF9JVAogIGluc21vZCBnZXR0ZXh0CmZpCnRlcm1pbmFsX291dHB1dCBnZnh0ZXJtCnNl
dCB0aW1lb3V0PTUKIyMjIEVORCAvZXRjL2dydWIuZC8wMF9oZWFkZXIgIyMjCgojIyMgQkVH
SU4gL2V0Yy9ncnViLmQvMDVfZGViaWFuX3RoZW1lICMjIwpzZXQgbWVudV9jb2xvcl9ub3Jt
YWw9Y3lhbi9ibHVlCnNldCBtZW51X2NvbG9yX2hpZ2hsaWdodD13aGl0ZS9ibHVlCiMjIyBF
TkQgL2V0Yy9ncnViLmQvMDVfZGViaWFuX3RoZW1lICMjIwoKIyMjIEJFR0lOIC9ldGMvZ3J1
Yi5kLzEwX2xpbnV4ICMjIwpmdW5jdGlvbiBnZnhtb2RlIHsKCXNldCBnZnhwYXlsb2FkPSIk
ezF9Igp9CnNldCBsaW51eF9nZnhfbW9kZT0KZXhwb3J0IGxpbnV4X2dmeF9tb2RlCm1lbnVl
bnRyeSAnRGViaWFuIEdOVS9MaW51eCcgLS1jbGFzcyBkZWJpYW4gLS1jbGFzcyBnbnUtbGlu
dXggLS1jbGFzcyBnbnUgLS1jbGFzcyBvcyAkbWVudWVudHJ5X2lkX29wdGlvbiAnZ251bGlu
dXgtc2ltcGxlLTNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2MWI1YTQ3NmExNCcgewoJbG9h
ZF92aWRlbwoJaW5zbW9kIGd6aW8KCWluc21vZCBwYXJ0X21zZG9zCglpbnNtb2QgZXh0MgoJ
c2V0IHJvb3Q9J2hkMCxtc2RvczEnCglpZiBbIHgkZmVhdHVyZV9wbGF0Zm9ybV9zZWFyY2hf
aGludCA9IHh5IF07IHRoZW4KCSAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNl
dD1yb290IC0taGludD0naGQwLG1zZG9zMScgIDNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2
MWI1YTQ3NmExNAoJZWxzZQoJICBzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0tc2V0
PXJvb3QgM2FiNTU5NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0CglmaQoJZWNobwkn
Q2FyaWNhbWVudG8gTGludXggMy4xMS0yLWFtZDY0Li4uJwoJbGludXgJL2Jvb3Qvdm1saW51
ei0zLjExLTItYW1kNjQgcm9vdD1VVUlEPTNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2MWI1
YTQ3NmExNCBybyBjb25zb2xlPXR0eTAgcXVpZXQKCWVjaG8JJ0NhcmljYW1lbnRvIHJhbWRp
c2sgaW5pemlhbGUuLi4nCglpbml0cmQJL2Jvb3QvaW5pdHJkLmltZy0zLjExLTItYW1kNjQK
fQpzdWJtZW51ICdPcHppb25pIGF2YW56YXRlIHBlciBEZWJpYW4gR05VL0xpbnV4JyAkbWVu
dWVudHJ5X2lkX29wdGlvbiAnZ251bGludXgtYWR2YW5jZWQtM2FiNTU5NjQtMDlkMS00ODUz
LWJlMzgtNjYxYjVhNDc2YTE0JyB7CgltZW51ZW50cnkgJ0RlYmlhbiBHTlUvTGludXgsIGNv
biBMaW51eCAzLjExLTItYW1kNjQnIC0tY2xhc3MgZGViaWFuIC0tY2xhc3MgZ251LWxpbnV4
IC0tY2xhc3MgZ251IC0tY2xhc3Mgb3MgJG1lbnVlbnRyeV9pZF9vcHRpb24gJ2dudWxpbnV4
LTMuMTEtMi1hbWQ2NC1hZHZhbmNlZC0zYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0
NzZhMTQnIHsKCQlsb2FkX3ZpZGVvCgkJaW5zbW9kIGd6aW8KCQlpbnNtb2QgcGFydF9tc2Rv
cwoJCWluc21vZCBleHQyCgkJc2V0IHJvb3Q9J2hkMCxtc2RvczEnCgkJaWYgWyB4JGZlYXR1
cmVfcGxhdGZvcm1fc2VhcmNoX2hpbnQgPSB4eSBdOyB0aGVuCgkJICBzZWFyY2ggLS1uby1m
bG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgLS1oaW50PSdoZDAsbXNkb3MxJyAgM2FiNTU5
NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0CgkJZWxzZQoJCSAgc2VhcmNoIC0tbm8t
ZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290IDNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2
MWI1YTQ3NmExNAoJCWZpCgkJZWNobwknQ2FyaWNhbWVudG8gTGludXggMy4xMS0yLWFtZDY0
Li4uJwoJCWxpbnV4CS9ib290L3ZtbGludXotMy4xMS0yLWFtZDY0IHJvb3Q9VVVJRD0zYWI1
NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZhMTQgcm8gY29uc29sZT10dHkwIHF1aWV0
CgkJZWNobwknQ2FyaWNhbWVudG8gcmFtZGlzayBpbml6aWFsZS4uLicKCQlpbml0cmQJL2Jv
b3QvaW5pdHJkLmltZy0zLjExLTItYW1kNjQKCX0KCW1lbnVlbnRyeSAnRGViaWFuIEdOVS9M
aW51eCwgY29uIExpbnV4IDMuMTEtMi1hbWQ2NCAobW9kYWxpdMOgIHJpcHJpc3Rpbm8pJyAt
LWNsYXNzIGRlYmlhbiAtLWNsYXNzIGdudS1saW51eCAtLWNsYXNzIGdudSAtLWNsYXNzIG9z
ICRtZW51ZW50cnlfaWRfb3B0aW9uICdnbnVsaW51eC0zLjExLTItYW1kNjQtcmVjb3Zlcnkt
M2FiNTU5NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0JyB7CgkJbG9hZF92aWRlbwoJ
CWluc21vZCBnemlvCgkJaW5zbW9kIHBhcnRfbXNkb3MKCQlpbnNtb2QgZXh0MgoJCXNldCBy
b290PSdoZDAsbXNkb3MxJwoJCWlmIFsgeCRmZWF0dXJlX3BsYXRmb3JtX3NlYXJjaF9oaW50
ID0geHkgXTsgdGhlbgoJCSAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1y
b290IC0taGludD0naGQwLG1zZG9zMScgIDNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2MWI1
YTQ3NmExNAoJCWVsc2UKCQkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9
cm9vdCAzYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZhMTQKCQlmaQoJCWVjaG8J
J0NhcmljYW1lbnRvIExpbnV4IDMuMTEtMi1hbWQ2NC4uLicKCQlsaW51eAkvYm9vdC92bWxp
bnV6LTMuMTEtMi1hbWQ2NCByb290PVVVSUQ9M2FiNTU5NjQtMDlkMS00ODUzLWJlMzgtNjYx
YjVhNDc2YTE0IHJvIHNpbmdsZSBjb25zb2xlPXR0eTAKCQllY2hvCSdDYXJpY2FtZW50byBy
YW1kaXNrIGluaXppYWxlLi4uJwoJCWluaXRyZAkvYm9vdC9pbml0cmQuaW1nLTMuMTEtMi1h
bWQ2NAoJfQoJbWVudWVudHJ5ICdEZWJpYW4gR05VL0xpbnV4LCBjb24gTGludXggMy4xMS0x
LWFtZDY0JyAtLWNsYXNzIGRlYmlhbiAtLWNsYXNzIGdudS1saW51eCAtLWNsYXNzIGdudSAt
LWNsYXNzIG9zICRtZW51ZW50cnlfaWRfb3B0aW9uICdnbnVsaW51eC0zLjExLTEtYW1kNjQt
YWR2YW5jZWQtM2FiNTU5NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0JyB7CgkJbG9h
ZF92aWRlbwoJCWluc21vZCBnemlvCgkJaW5zbW9kIHBhcnRfbXNkb3MKCQlpbnNtb2QgZXh0
MgoJCXNldCByb290PSdoZDAsbXNkb3MxJwoJCWlmIFsgeCRmZWF0dXJlX3BsYXRmb3JtX3Nl
YXJjaF9oaW50ID0geHkgXTsgdGhlbgoJCSAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVp
ZCAtLXNldD1yb290IC0taGludD0naGQwLG1zZG9zMScgIDNhYjU1OTY0LTA5ZDEtNDg1My1i
ZTM4LTY2MWI1YTQ3NmExNAoJCWVsc2UKCQkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1
aWQgLS1zZXQ9cm9vdCAzYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZhMTQKCQlm
aQoJCWVjaG8JJ0NhcmljYW1lbnRvIExpbnV4IDMuMTEtMS1hbWQ2NC4uLicKCQlsaW51eAkv
Ym9vdC92bWxpbnV6LTMuMTEtMS1hbWQ2NCByb290PVVVSUQ9M2FiNTU5NjQtMDlkMS00ODUz
LWJlMzgtNjYxYjVhNDc2YTE0IHJvIGNvbnNvbGU9dHR5MCBxdWlldAoJCWVjaG8JJ0Nhcmlj
YW1lbnRvIHJhbWRpc2sgaW5pemlhbGUuLi4nCgkJaW5pdHJkCS9ib290L2luaXRyZC5pbWct
My4xMS0xLWFtZDY0Cgl9CgltZW51ZW50cnkgJ0RlYmlhbiBHTlUvTGludXgsIGNvbiBMaW51
eCAzLjExLTEtYW1kNjQgKG1vZGFsaXTDoCByaXByaXN0aW5vKScgLS1jbGFzcyBkZWJpYW4g
LS1jbGFzcyBnbnUtbGludXggLS1jbGFzcyBnbnUgLS1jbGFzcyBvcyAkbWVudWVudHJ5X2lk
X29wdGlvbiAnZ251bGludXgtMy4xMS0xLWFtZDY0LXJlY292ZXJ5LTNhYjU1OTY0LTA5ZDEt
NDg1My1iZTM4LTY2MWI1YTQ3NmExNCcgewoJCWxvYWRfdmlkZW8KCQlpbnNtb2QgZ3ppbwoJ
CWluc21vZCBwYXJ0X21zZG9zCgkJaW5zbW9kIGV4dDIKCQlzZXQgcm9vdD0naGQwLG1zZG9z
MScKCQlpZiBbIHgkZmVhdHVyZV9wbGF0Zm9ybV9zZWFyY2hfaGludCA9IHh5IF07IHRoZW4K
CQkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAtLWhpbnQ9J2hk
MCxtc2RvczEnICAzYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZhMTQKCQllbHNl
CgkJICBzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgM2FiNTU5NjQt
MDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0CgkJZmkKCQllY2hvCSdDYXJpY2FtZW50byBM
aW51eCAzLjExLTEtYW1kNjQuLi4nCgkJbGludXgJL2Jvb3Qvdm1saW51ei0zLjExLTEtYW1k
NjQgcm9vdD1VVUlEPTNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2MWI1YTQ3NmExNCBybyBz
aW5nbGUgY29uc29sZT10dHkwCgkJZWNobwknQ2FyaWNhbWVudG8gcmFtZGlzayBpbml6aWFs
ZS4uLicKCQlpbml0cmQJL2Jvb3QvaW5pdHJkLmltZy0zLjExLTEtYW1kNjQKCX0KCW1lbnVl
bnRyeSAnRGViaWFuIEdOVS9MaW51eCwgY29uIExpbnV4IDMuMTAtMy1hbWQ2NCcgLS1jbGFz
cyBkZWJpYW4gLS1jbGFzcyBnbnUtbGludXggLS1jbGFzcyBnbnUgLS1jbGFzcyBvcyAkbWVu
dWVudHJ5X2lkX29wdGlvbiAnZ251bGludXgtMy4xMC0zLWFtZDY0LWFkdmFuY2VkLTNhYjU1
OTY0LTA5ZDEtNDg1My1iZTM4LTY2MWI1YTQ3NmExNCcgewoJCWxvYWRfdmlkZW8KCQlpbnNt
b2QgZ3ppbwoJCWluc21vZCBwYXJ0X21zZG9zCgkJaW5zbW9kIGV4dDIKCQlzZXQgcm9vdD0n
aGQwLG1zZG9zMScKCQlpZiBbIHgkZmVhdHVyZV9wbGF0Zm9ybV9zZWFyY2hfaGludCA9IHh5
IF07IHRoZW4KCQkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAt
LWhpbnQ9J2hkMCxtc2RvczEnICAzYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZh
MTQKCQllbHNlCgkJICBzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3Qg
M2FiNTU5NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0CgkJZmkKCQllY2hvCSdDYXJp
Y2FtZW50byBMaW51eCAzLjEwLTMtYW1kNjQuLi4nCgkJbGludXgJL2Jvb3Qvdm1saW51ei0z
LjEwLTMtYW1kNjQgcm9vdD1VVUlEPTNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2MWI1YTQ3
NmExNCBybyBjb25zb2xlPXR0eTAgcXVpZXQKCQllY2hvCSdDYXJpY2FtZW50byByYW1kaXNr
IGluaXppYWxlLi4uJwoJCWluaXRyZAkvYm9vdC9pbml0cmQuaW1nLTMuMTAtMy1hbWQ2NAoJ
fQoJbWVudWVudHJ5ICdEZWJpYW4gR05VL0xpbnV4LCBjb24gTGludXggMy4xMC0zLWFtZDY0
IChtb2RhbGl0w6AgcmlwcmlzdGlubyknIC0tY2xhc3MgZGViaWFuIC0tY2xhc3MgZ251LWxp
bnV4IC0tY2xhc3MgZ251IC0tY2xhc3Mgb3MgJG1lbnVlbnRyeV9pZF9vcHRpb24gJ2dudWxp
bnV4LTMuMTAtMy1hbWQ2NC1yZWNvdmVyeS0zYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFi
NWE0NzZhMTQnIHsKCQlsb2FkX3ZpZGVvCgkJaW5zbW9kIGd6aW8KCQlpbnNtb2QgcGFydF9t
c2RvcwoJCWluc21vZCBleHQyCgkJc2V0IHJvb3Q9J2hkMCxtc2RvczEnCgkJaWYgWyB4JGZl
YXR1cmVfcGxhdGZvcm1fc2VhcmNoX2hpbnQgPSB4eSBdOyB0aGVuCgkJICBzZWFyY2ggLS1u
by1mbG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgLS1oaW50PSdoZDAsbXNkb3MxJyAgM2Fi
NTU5NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0CgkJZWxzZQoJCSAgc2VhcmNoIC0t
bm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290IDNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4
LTY2MWI1YTQ3NmExNAoJCWZpCgkJZWNobwknQ2FyaWNhbWVudG8gTGludXggMy4xMC0zLWFt
ZDY0Li4uJwoJCWxpbnV4CS9ib290L3ZtbGludXotMy4xMC0zLWFtZDY0IHJvb3Q9VVVJRD0z
YWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZhMTQgcm8gc2luZ2xlIGNvbnNvbGU9
dHR5MAoJCWVjaG8JJ0NhcmljYW1lbnRvIHJhbWRpc2sgaW5pemlhbGUuLi4nCgkJaW5pdHJk
CS9ib290L2luaXRyZC5pbWctMy4xMC0zLWFtZDY0Cgl9CgltZW51ZW50cnkgJ0RlYmlhbiBH
TlUvTGludXgsIGNvbiBMaW51eCAzLjEwLTItYW1kNjQnIC0tY2xhc3MgZGViaWFuIC0tY2xh
c3MgZ251LWxpbnV4IC0tY2xhc3MgZ251IC0tY2xhc3Mgb3MgJG1lbnVlbnRyeV9pZF9vcHRp
b24gJ2dudWxpbnV4LTMuMTAtMi1hbWQ2NC1hZHZhbmNlZC0zYWI1NTk2NC0wOWQxLTQ4NTMt
YmUzOC02NjFiNWE0NzZhMTQnIHsKCQlsb2FkX3ZpZGVvCgkJaW5zbW9kIGd6aW8KCQlpbnNt
b2QgcGFydF9tc2RvcwoJCWluc21vZCBleHQyCgkJc2V0IHJvb3Q9J2hkMCxtc2RvczEnCgkJ
aWYgWyB4JGZlYXR1cmVfcGxhdGZvcm1fc2VhcmNoX2hpbnQgPSB4eSBdOyB0aGVuCgkJICBz
ZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgLS1oaW50PSdoZDAsbXNk
b3MxJyAgM2FiNTU5NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0CgkJZWxzZQoJCSAg
c2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290IDNhYjU1OTY0LTA5ZDEt
NDg1My1iZTM4LTY2MWI1YTQ3NmExNAoJCWZpCgkJZWNobwknQ2FyaWNhbWVudG8gTGludXgg
My4xMC0yLWFtZDY0Li4uJwoJCWxpbnV4CS9ib290L3ZtbGludXotMy4xMC0yLWFtZDY0IHJv
b3Q9VVVJRD0zYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZhMTQgcm8gY29uc29s
ZT10dHkwIHF1aWV0CgkJZWNobwknQ2FyaWNhbWVudG8gcmFtZGlzayBpbml6aWFsZS4uLicK
CQlpbml0cmQJL2Jvb3QvaW5pdHJkLmltZy0zLjEwLTItYW1kNjQKCX0KCW1lbnVlbnRyeSAn
RGViaWFuIEdOVS9MaW51eCwgY29uIExpbnV4IDMuMTAtMi1hbWQ2NCAobW9kYWxpdMOgIHJp
cHJpc3Rpbm8pJyAtLWNsYXNzIGRlYmlhbiAtLWNsYXNzIGdudS1saW51eCAtLWNsYXNzIGdu
dSAtLWNsYXNzIG9zICRtZW51ZW50cnlfaWRfb3B0aW9uICdnbnVsaW51eC0zLjEwLTItYW1k
NjQtcmVjb3ZlcnktM2FiNTU5NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0JyB7CgkJ
bG9hZF92aWRlbwoJCWluc21vZCBnemlvCgkJaW5zbW9kIHBhcnRfbXNkb3MKCQlpbnNtb2Qg
ZXh0MgoJCXNldCByb290PSdoZDAsbXNkb3MxJwoJCWlmIFsgeCRmZWF0dXJlX3BsYXRmb3Jt
X3NlYXJjaF9oaW50ID0geHkgXTsgdGhlbgoJCSAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMt
dXVpZCAtLXNldD1yb290IC0taGludD0naGQwLG1zZG9zMScgIDNhYjU1OTY0LTA5ZDEtNDg1
My1iZTM4LTY2MWI1YTQ3NmExNAoJCWVsc2UKCQkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZz
LXV1aWQgLS1zZXQ9cm9vdCAzYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZhMTQK
CQlmaQoJCWVjaG8JJ0NhcmljYW1lbnRvIExpbnV4IDMuMTAtMi1hbWQ2NC4uLicKCQlsaW51
eAkvYm9vdC92bWxpbnV6LTMuMTAtMi1hbWQ2NCByb290PVVVSUQ9M2FiNTU5NjQtMDlkMS00
ODUzLWJlMzgtNjYxYjVhNDc2YTE0IHJvIHNpbmdsZSBjb25zb2xlPXR0eTAKCQllY2hvCSdD
YXJpY2FtZW50byByYW1kaXNrIGluaXppYWxlLi4uJwoJCWluaXRyZAkvYm9vdC9pbml0cmQu
aW1nLTMuMTAtMi1hbWQ2NAoJfQoJbWVudWVudHJ5ICdEZWJpYW4gR05VL0xpbnV4LCBjb24g
TGludXggMy4yLjAtNC1hbWQ2NCcgLS1jbGFzcyBkZWJpYW4gLS1jbGFzcyBnbnUtbGludXgg
LS1jbGFzcyBnbnUgLS1jbGFzcyBvcyAkbWVudWVudHJ5X2lkX29wdGlvbiAnZ251bGludXgt
My4yLjAtNC1hbWQ2NC1hZHZhbmNlZC0zYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0
NzZhMTQnIHsKCQlsb2FkX3ZpZGVvCgkJaW5zbW9kIGd6aW8KCQlpbnNtb2QgcGFydF9tc2Rv
cwoJCWluc21vZCBleHQyCgkJc2V0IHJvb3Q9J2hkMCxtc2RvczEnCgkJaWYgWyB4JGZlYXR1
cmVfcGxhdGZvcm1fc2VhcmNoX2hpbnQgPSB4eSBdOyB0aGVuCgkJICBzZWFyY2ggLS1uby1m
bG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgLS1oaW50PSdoZDAsbXNkb3MxJyAgM2FiNTU5
NjQtMDlkMS00ODUzLWJlMzgtNjYxYjVhNDc2YTE0CgkJZWxzZQoJCSAgc2VhcmNoIC0tbm8t
ZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290IDNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2
MWI1YTQ3NmExNAoJCWZpCgkJZWNobwknQ2FyaWNhbWVudG8gTGludXggMy4yLjAtNC1hbWQ2
NC4uLicKCQlsaW51eAkvYm9vdC92bWxpbnV6LTMuMi4wLTQtYW1kNjQgcm9vdD1VVUlEPTNh
YjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2MWI1YTQ3NmExNCBybyBjb25zb2xlPXR0eTAgcXVp
ZXQKCQllY2hvCSdDYXJpY2FtZW50byByYW1kaXNrIGluaXppYWxlLi4uJwoJCWluaXRyZAkv
Ym9vdC9pbml0cmQuaW1nLTMuMi4wLTQtYW1kNjQKCX0KCW1lbnVlbnRyeSAnRGViaWFuIEdO
VS9MaW51eCwgY29uIExpbnV4IDMuMi4wLTQtYW1kNjQgKG1vZGFsaXTDoCByaXByaXN0aW5v
KScgLS1jbGFzcyBkZWJpYW4gLS1jbGFzcyBnbnUtbGludXggLS1jbGFzcyBnbnUgLS1jbGFz
cyBvcyAkbWVudWVudHJ5X2lkX29wdGlvbiAnZ251bGludXgtMy4yLjAtNC1hbWQ2NC1yZWNv
dmVyeS0zYWI1NTk2NC0wOWQxLTQ4NTMtYmUzOC02NjFiNWE0NzZhMTQnIHsKCQlsb2FkX3Zp
ZGVvCgkJaW5zbW9kIGd6aW8KCQlpbnNtb2QgcGFydF9tc2RvcwoJCWluc21vZCBleHQyCgkJ
c2V0IHJvb3Q9J2hkMCxtc2RvczEnCgkJaWYgWyB4JGZlYXR1cmVfcGxhdGZvcm1fc2VhcmNo
X2hpbnQgPSB4eSBdOyB0aGVuCgkJICBzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0t
c2V0PXJvb3QgLS1oaW50PSdoZDAsbXNkb3MxJyAgM2FiNTU5NjQtMDlkMS00ODUzLWJlMzgt
NjYxYjVhNDc2YTE0CgkJZWxzZQoJCSAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAt
LXNldD1yb290IDNhYjU1OTY0LTA5ZDEtNDg1My1iZTM4LTY2MWI1YTQ3NmExNAoJCWZpCgkJ
ZWNobwknQ2FyaWNhbWVudG8gTGludXggMy4yLjAtNC1hbWQ2NC4uLicKCQlsaW51eAkvYm9v
dC92bWxpbnV6LTMuMi4wLTQtYW1kNjQgcm9vdD1VVUlEPTNhYjU1OTY0LTA5ZDEtNDg1My1i
ZTM4LTY2MWI1YTQ3NmExNCBybyBzaW5nbGUgY29uc29sZT10dHkwCgkJZWNobwknQ2FyaWNh
bWVudG8gcmFtZGlzayBpbml6aWFsZS4uLicKCQlpbml0cmQJL2Jvb3QvaW5pdHJkLmltZy0z
LjIuMC00LWFtZDY0Cgl9Cn0KCiMjIyBFTkQgL2V0Yy9ncnViLmQvMTBfbGludXggIyMjCgoj
IyMgQkVHSU4gL2V0Yy9ncnViLmQvMjBfbGludXhfeGVuICMjIwoKIyMjIEVORCAvZXRjL2dy
dWIuZC8yMF9saW51eF94ZW4gIyMjCgojIyMgQkVHSU4gL2V0Yy9ncnViLmQvMzBfb3MtcHJv
YmVyICMjIwojIyMgRU5EIC9ldGMvZ3J1Yi5kLzMwX29zLXByb2JlciAjIyMKCiMjIyBCRUdJ
TiAvZXRjL2dydWIuZC8zMF91ZWZpLWZpcm13YXJlICMjIwojIyMgRU5EIC9ldGMvZ3J1Yi5k
LzMwX3VlZmktZmlybXdhcmUgIyMjCgojIyMgQkVHSU4gL2V0Yy9ncnViLmQvNDBfY3VzdG9t
ICMjIwojIFRoaXMgZmlsZSBwcm92aWRlcyBhbiBlYXN5IHdheSB0byBhZGQgY3VzdG9tIG1l
bnUgZW50cmllcy4gIFNpbXBseSB0eXBlIHRoZQojIG1lbnUgZW50cmllcyB5b3Ugd2FudCB0
byBhZGQgYWZ0ZXIgdGhpcyBjb21tZW50LiAgQmUgY2FyZWZ1bCBub3QgdG8gY2hhbmdlCiMg
dGhlICdleGVjIHRhaWwnIGxpbmUgYWJvdmUuCiMjIyBFTkQgL2V0Yy9ncnViLmQvNDBfY3Vz
dG9tICMjIwoKIyMjIEJFR0lOIC9ldGMvZ3J1Yi5kLzQxX2N1c3RvbSAjIyMKaWYgWyAtZiAg
JHtjb25maWdfZGlyZWN0b3J5fS9jdXN0b20uY2ZnIF07IHRoZW4KICBzb3VyY2UgJHtjb25m
aWdfZGlyZWN0b3J5fS9jdXN0b20uY2ZnCmVsaWYgWyAteiAiJHtjb25maWdfZGlyZWN0b3J5
fSIgLWEgLWYgICRwcmVmaXgvY3VzdG9tLmNmZyBdOyB0aGVuCiAgc291cmNlICRwcmVmaXgv
Y3VzdG9tLmNmZzsKZmkKIyMjIEVORCAvZXRjL2dydWIuZC80MV9jdXN0b20gIyMjCg==
--------------060303010209090302010306--

