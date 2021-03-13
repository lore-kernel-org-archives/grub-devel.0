Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lLCWV-0003BT-TY
	for mharc-grub-devel@gnu.org; Sat, 13 Mar 2021 17:14:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48116)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lLCWT-0003B5-Qe
 for grub-devel@gnu.org; Sat, 13 Mar 2021 17:14:13 -0500
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233]:34851)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lLCWE-0006XL-S3
 for grub-devel@gnu.org; Sat, 13 Mar 2021 17:14:13 -0500
Received: by mail-oi1-x233.google.com with SMTP id u6so23398949oic.2
 for <grub-devel@gnu.org>; Sat, 13 Mar 2021 14:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=subject:from:to:cc:references:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=2f8xVBdw7J5+/1dSY/L6H6sZ0utHGl7hOqOfioD16FM=;
 b=s5Z+BLW7PAv/DhgWJsPkbrQV/Mk7ipjgkpE+2EzS+RdQuvznmV618rCosWgUpmzgsZ
 J4MTx/bpZ/NLQeBrJFWoPRIwDS7W52hOg9GfduXl1gj22cNKk3r7YlbVP1ZA2p9NWceu
 UmJTd7H7/S5Kf8CfWuMBsjWZD4S7fxARb3EgpGjUzFnJ9J2NpNN+23n1W4nPdcOOMMtm
 Ga0TwBlhmG0rR+oPJRIIQ4YFGc21VDPdUx+/83wo8EC9Nixa5tG8O1ZsRfAVvsH/FqlZ
 7KD2tl1+tb19Ej3ipHAyS4ZpqHGMpd+maEO56gy6ax14M6QdrjWYydBrUklNwjDx587D
 C4lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:from:to:cc:references:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=2f8xVBdw7J5+/1dSY/L6H6sZ0utHGl7hOqOfioD16FM=;
 b=YuZ7RBKD7vTzfZU0mWGqzzch7O6wBdrex/XJXV6WWUjquEa7sFYxNM/mUMVG61IvHx
 FrVl3RyjvmbwdvnbJA2hX02mC6nv1DQUd+dUXm5GqwHifIPfSEgcdRs3StxPHGg80xZV
 uj/39G0hPgllxMxrLzwtlxGlkspMqaoYS8zFVzxCvHArFvy7ZOq9VZxqKb7RtCpUR4rK
 iLaDdxAKd17H64vEf0zGaiHqxa9rRXGaoU039WI3YzVrKwvUyfTzAzOwvB7i8z0XKGfa
 Qhzt9CLngo/Diim3lF1gIBljRwIueQgR3p4zAEPK2mJSiIi4pCC7IFJhPJ0XPmH0JBea
 0Jbg==
X-Gm-Message-State: AOAM530Nts6r5swZgnMUpnwgcsFyuSHo+NPnFNB1Y78cbnRcZtzwKfdp
 9Y+9doGW9PCkodyvIlek8v2zZUt508g=
X-Google-Smtp-Source: ABdhPJwmZ2ERix1CKqDWVjpNIyfvFyGjtIjVtoWiUXQbbjHlv9Tl4ylC5RRhR7J08uYVwBs2Mr4MZQ==
X-Received: by 2002:a05:6808:2d6:: with SMTP id a22mr34811oid.18.1615673636614; 
 Sat, 13 Mar 2021 14:13:56 -0800 (PST)
Received: from [192.168.0.91] (cpe-70-94-157-206.satx.res.rr.com.
 [70.94.157.206])
 by smtp.gmail.com with ESMTPSA id i20sm4470214otf.17.2021.03.13.14.13.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 13 Mar 2021 14:13:55 -0800 (PST)
Subject: Re: GRUB 2.06~rc1 released
From: Bruce Dubbs <bruce.dubbs@gmail.com>
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
 <7784ab76-673e-23b4-80d7-6a8a9456bf8d@gmail.com>
 <20210312171530.405df327@crass-HP-ZBook-15-G2>
 <95f2e6a5-1715-389b-73fe-6d3dea97369a@gmail.com>
Message-ID: <caf05cb1-8232-d004-e712-96a0c5797af4@gmail.com>
Date: Sat, 13 Mar 2021 16:13:54 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <95f2e6a5-1715-389b-73fe-6d3dea97369a@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::233;
 envelope-from=bruce.dubbs@gmail.com; helo=mail-oi1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 13 Mar 2021 22:14:14 -0000

On 3/12/21 5:48 PM, Bruce Dubbs wrote:
> On 3/12/21 5:25 PM, Glenn Washburn wrote:
>> Hi Bruce,
>>
>> On Fri, 12 Mar 2021 15:30:01 -0600
>> Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
>>
>>> On 3/12/21 1:57 PM, Daniel Kiper wrote:

[snip]

>>> For LFS, we do a very simple build in a sparse environment.  Here are
>>> a few observations.
>>>
>>> We use:
>>>
>>> ./configure --prefix=/usr          \
>>>               --sbindir=/sbin        \
>>>               --sysconfdir=/etc      \
>>>               --disable-efiemu       \
>>>               --disable-werror

[snip]

>> I'm curious, what compiler and version are you using?
> 
> $ gcc --version
> gcc (GCC) 10.2.0
> 
> $ bison --version
> bison (GNU Bison) 3.7.5
> 
>>> For make check, I get 43 failures.  Many appear to be due to our
>>> sparse environment.  In most cases I think these tests should be SKIP
>>> instead of FAIL, but I'll follow up with a more detailed report later.
>>
>> I'm looking forward to the report. I think ideally the tests should use
>> a very minimal common set of utilities (with some obvious exceptions
>> like qemu and mkfs.*). The tests should only SKIP if its not an
>> appropriate test for the configured target. More likely, they should
>> ERROR to indicated that there was a failure to run the test, not a
>> failure of what the test was testing. This lets the tester know that
>> there's likely an environmental issue that needs to be fixed to get
>> tests working as they should.

I'll note that several tests require being run as the root user.  I 
cannot find where that is specified.  I only figured that out by 
directly looking at the test scripts.

When I build in a full LFS/BLFS system I get:

# TOTAL: 82
# PASS:  67
# SKIP:  11
# XFAIL: 0
# FAIL:  4
# XPASS: 0
# ERROR: 0

The SKIPs are due to not having the expected executables.
squashfs_test
hfsplus_test
minixfs_test
f2fs_test
nilfs2_test
romfs_test
exfat_test
udf_test
hfs_test
zfs_test
lzocompress_test
   This test depends on an lzop executable which in not a part of the
   xz-5.2.5 distribution.  I found it is from a lzop source package which
   is new to us at LFS.

I doubt many systems will have most of the the software needed for these 
tests, but perhaps a listing of what GRUB expects would be useful.

The FAILing tests are a bit more troubling:
reiserfs_test
   mount: /tmp/tmp.t6gBOmoH4g/reiserfs_old_rw: can't read superblock on
   /dev/loop0.
   MOUNT FAILED.

   I have reiserfsprogs-3.6.27 installed.
   ----
fat_test
   mkfs.vfat: Labels with characters *?.,;:/\|+=<>[]" are not allowed
   mkfs.fat 4.2 (2021-01-31)
   FAIL fat_test (exit status: 1)

   I have dosfstools-4.2 installed.
   ----
btrfs_test
   ERROR: invalid sectorsize 256, expected range is [4K, 64K]
   btrfs-progs v5.10.1
   See http://btrfs.wiki.kernel.org for more information.
   FAIL btrfs_test (exit status: 1)

   I have btrfs-progs-v5.10.1 installed.
   ----
grub_func_test
   FAIL grub_func_test (exit status: 1)

   I cannot determine from the test what is expected.
   ----

It would appear that many of the GRUB regression test results are distro 
specific and not really GRUB tests.

   -- Bruce

