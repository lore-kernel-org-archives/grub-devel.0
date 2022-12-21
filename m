Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7u8Y-0007UM-Hx
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 03:07:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p7u8W-0007Tt-W6
 for grub-devel@gnu.org; Wed, 21 Dec 2022 03:07:37 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p7u8T-0008AN-As
 for grub-devel@gnu.org; Wed, 21 Dec 2022 03:07:36 -0500
Received: by mail-pg1-x52c.google.com with SMTP id f9so9916183pgf.7
 for <grub-devel@gnu.org>; Wed, 21 Dec 2022 00:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Ll2pXIx8VlZaSBUu2BkrSO4pOqOelmUvMH6T7E05/fI=;
 b=nYttZXHxnlAMRH+6fndKi/8KD9o5QkzM+Ayxytl4Ek8HW8LMVZN5Az/TGqCjrovqqq
 UQ9TIBrHiUwY75fsOi7iTpP2+8hVF+hxL+fxHQB2OXraxDWQyFDuvkcjdP1kxsxDpoIG
 rWE1WhhzJSekayUwhCVDQQwJ7LNVexr+cgeNEu+YCavsa5OsIn6tHAQ5KqYIXxKcztGR
 BfIWf4sYnxGTKnBgmA4VpzXp+2hILywj85qBWN3Bb0NCJyBjYOwTDBhZK6gsB6LWPOfE
 1idgCBjHPUDTha+X7vLtj+EjtAtDW6/nIDFWzhHCOTKFG3rxuoprgQzS/41dbD0aCvIq
 fl5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Ll2pXIx8VlZaSBUu2BkrSO4pOqOelmUvMH6T7E05/fI=;
 b=u1L8JcsmAkzNc4+UoZm/fWMArB+WXpgDpxBw4jfTbg76zaJjpscGbNYU7KQUi3wcvl
 qDLVbezPzgJYWpeMT9zDWXd+edYFCzqISCga85DdfZPrcuZe+NGJ/fdQkDaeVIRQc9Cp
 yIrBY0cduWLp+1YnTRlY1gIeyyv1UGHTOKQtNWJvdRenGNDiKGbXusQz0mgNPQGM2iyu
 uojqF2t1bn3jcX7n/HoJL3bxNHY5bUFtA6Sqk6FHk37yfsyET4hRYCwOeaq70o3trgfs
 K50wc37cxKKHCY4m6EhfMaM6j8+cnQmPT5xtQgPTNqZI7iBVGTsxr7+C30o7PUNwLSW8
 m5Ew==
X-Gm-Message-State: AFqh2kqFBmnhXznwi1i2ZmPstEk47zZBwZtJek9m4bjt9PvaBgMfZg9G
 kAhVTl46TcE2vCdcsX67O84=
X-Google-Smtp-Source: AMrXdXshd9QruwFy+AOvRREWKMzn6orPBwc7jJkXdNB35ncZcmMror3VvdXjz2PbmGvWCTS5WEAGhg==
X-Received: by 2002:a05:6a00:1c9f:b0:576:84ae:59a with SMTP id
 y31-20020a056a001c9f00b0057684ae059amr1397938pfw.3.1671610051881; 
 Wed, 21 Dec 2022 00:07:31 -0800 (PST)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 v10-20020a62c30a000000b0057ef1262347sm10172074pfg.19.2022.12.21.00.07.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 21 Dec 2022 00:07:31 -0800 (PST)
Message-ID: <8db3949b-5840-3b1d-fc21-af149705cad9@gmail.com>
Date: Wed, 21 Dec 2022 16:07:27 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.6.0
Subject: Re: [RFC PATCH] kern/dl: Add module version check
Content-Language: en-US
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, Pete Batard <pete@akeo.ie>,
 Robbie Harwood <rharwood@redhat.com>
References: <20221219153329.154238-1-zhangboyang.id@gmail.com>
 <20221220130422.759c3ba1@crass-HP-ZBook-15-G2>
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <20221220130422.759c3ba1@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pg1-x52c.google.com
X-Spam_score_int: -32
X-Spam_score: -3.3
X-Spam_bar: ---
X-Spam_report: (-3.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-1.161, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 21 Dec 2022 08:07:37 -0000

Hi,

On 2022/12/21 03:04, Glenn Washburn wrote:
> On Mon, 19 Dec 2022 23:33:29 +0800
> Zhang Boyang <zhangboyang.id@gmail.com> wrote:
> 
>> This patch add version information to GRUB modules. Specifically,
>> PACKAGE_VERSION is embedded as null-terminated string in .modver
>> section. This string is checked at module loading time. That module
>> will be rejected if mismatch is found. This will prevent loading
>> modules from different versions of GRUB.
>>
>> It should be pointed out that the version string is only consisted of
>> PACKAGE_VERSION. Any difference not reflected in PACKAGE_VERSION is
>> not noticed by version check (e.g. configure options).
> 
> Is this solving a real world problem? I've been loading modules from
> other GRUB versions for years and have yet to notice an issue. Though,
> I do see where issues could occur.
> 

The main purpose is to implement truly loadable modules in secure boot 
environment (please see my reply to Robbie for details, 
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00228.html  ). 
But I did encountered strange crashes with mismatched modules, when 
using stock debian grub modules with latest git grub, on both UEFI and 
BIOS. If you are interested, here are reproducible steps:

1) Please install a fresh Debian (without GUI) into a virtual machine 
from debian-11.6.0-amd64-netinst.iso (Secure boot need to be disabled if 
using UEFI)

2) Build latest GRUB from git using these commands
sudo apt update
sudo apt install build-essential git
sudo apt build-dep grub2
git clone https://git.savannah.gnu.org/git/grub.git
cd grub
./bootstrap
./configure --prefix=/usr/local --with-platform=efi  # or 
--with-platform=pc if using BIOS
make -j2
sudo make install

3) Backup stock debian GRUB modules
sudo mv /boot/grub/x86_64-efi /boot/grub/x86_64-efi.debian  # replace 
x86_64-efi with i386-pc if using BIOS, the same below

4) Install our build
sudo /usr/local/sbin/grub-install  # add /dev/sda or similar if using BIOS

5) Replace modules with stock modules
sudo mv /boot/grub/x86_64-efi /boot/grub/x86_64-efi.mybuild
sudo mv /boot/grub/x86_64-efi.debian /boot/grub/x86_64-efi

6) Reboot. GRUB should crash with messages like this:
Loading Linux 5.10.0-20-amd64 ...
452: out of range pointer: 0x3ff8da10

Aborted. Press any key to exit.


I ran `git bisect` and it reports this problem is introduced by 
052e6068be62 ("mm: When adding a region, merge with region after as well 
as before"). This commit changed the layout of `struct grub_mm_region`, 
which is both used in main program and "relocator.mod", so the module 
will read the wrong field and crashes GRUB.

> There are two use cases that I understand this patch to potentially
> break, which I think should continue to be supported. The first use
> case is using isos which support the semi-standard loopback.cfg[1]. The
> vast majority, if not all, of the uses of the loopback.cfg for loopback
> mounted isos (eg. autoiso.cfg and isodetect.cfg) will create menu
> entries where $root is set to the loopbacked iso file and then the
> loopback.cfg is run. This patch could cause these created menu entries
> to be broken if the modules needed for the commands in the loopback.cfg
> have not been loaded ahead of time. This is because the $root is now
> pointing to the iso device and, assuming $prefix has no device
> component (usually the case), then modules will be attempted to be
> loaded from the iso, not from the running grub install.
> 
> The other use case, which I use to boot my system, is having one GRUB
> install load the grub.cfg of another GRUB install. Similar to the first
> use case, the issue is that $root changed from the device of the
> running GRUB to the device where the grub.cfg to be loaded is located.
> So module loading, again, will attempted for modules that are not for
> the running GRUB.
> 

There seems no API/ABI compatibility guarantees in GRUB. So I don't 
think it is a good idea to mix different versions of main program and 
modules, and it should be consider unsupported (although it works in 
most situations). It is possible to avoid this by preloading modules 
before changing $root and/or $prefix (insmod will be no-op if given 
module name is already exists).

> I'm not opposed in principle to adding a module version check, if these
> issues can be resolved/mitigated. At a minimum it should be easy to
> disable at build time (ie. a configure option to disable), and perhaps
> even having it disabled by default for a release cycle. Another, more
> flexible solution is to allow it to be enabled at runtime through a
> special variable check (eg. grub_module_check=1).
> 

Since this check is mainly designed for secure boot environments, I 
think the best way to revise this patch is to only enforce this check if 
grub is in lockdown mode (e.g. secure boot enabled). If not in lockdown 
mode, emit a warning but still load such mismatched module. Would you 
mind this solution (a ugly warning will be displayed if mismatched 
module is loaded) ?

Best Regards,
Zhang Boyang

> Glenn
> 
> [1] https://www.supergrubdisk.org/wiki/Loopback.cfg

