Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUxrJ-0004dV-SZ
	for mharc-grub-devel@gnu.org; Tue, 20 Oct 2020 16:03:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48734)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1kUxrG-0004bg-Af
 for grub-devel@gnu.org; Tue, 20 Oct 2020 16:03:47 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e]:43836)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1kUxrD-0004O1-QY
 for grub-devel@gnu.org; Tue, 20 Oct 2020 16:03:45 -0400
Received: by mail-wr1-x42e.google.com with SMTP id g12so3952984wrp.10
 for <grub-devel@gnu.org>; Tue, 20 Oct 2020 13:03:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=akeo-ie.20150623.gappssmtp.com; s=20150623;
 h=from:subject:to:references:message-id:date:user-agent:mime-version
 :in-reply-to:content-language:content-transfer-encoding;
 bh=y+ooPf1a30a+gFw/1XyN7/a1CY0yJ3PV63XJs/mz2iE=;
 b=OirMG8zhOTXRH5arzwdQZkcI3878PyXl2j3UJUWK/7MPf0V7174VvoCHMQkgljxrHu
 w5K7V4akVeuveicTHPF4shVeiwBOEYfE2zey5TGMROzOCOkxI7V2b4WYm21Hr3Qxd/NQ
 DXbEEYfFS4q1lSQvzAz7ENyusfYBQMq2HvbuJ6aIUgb/hs6R1unmURefccC/yyhdh/Y6
 4YgivxGSlieTxeJr7YlLJLuFFF+dfKYEe4aA8KngjtoaOV5fHpDo14DdCS9H3Pbja036
 R2TLFvnk3ln5IhmtsgSB2NHNsgbxOwqw6PJ2Lnro3nvDmyDage01jKeIoTQig55I36Y9
 U2gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:subject:to:references:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=y+ooPf1a30a+gFw/1XyN7/a1CY0yJ3PV63XJs/mz2iE=;
 b=MHIjmT4lqeQNLVQzAYApWXXt70/AO+Wsng9FgQuXXlETLRl4HEpnAMZPAiTeZnRunl
 VvURRkexc/id+GeBYhJuPCtLwrH6gN1NKP5ZWmZSGVyxKupgzUTllnx/ghfSVBCm5v/H
 WGsODtE/bkS4rIWm7R8Bvvrf6H080OWsCPAcebxh2F5AYq/IMbeShRo2NqWh6sZNkEor
 u+e2HNvawCpGUyQJkTBOpvctzSmC0WLjU60bGXvji4LZnmoIlTchz0ikRNNoZLdCW/cQ
 UMaTnqG0Jj9JmtQiwZzkZwZKkq56aOMdMAFACoE8d5zZXfMalnusR6xj9fvP9eVqk/Ox
 dT7w==
X-Gm-Message-State: AOAM530ZySzXiuUfDsFwcNh6yakLYXzqjLNCScL707Db0BIru6nbK84U
 Uavs8/uGQqnyabpR4N3HaDyTt2OTRqliYcci
X-Google-Smtp-Source: ABdhPJy1pWkyqKXG8vnfj091DBoDar+fiUt/LtBdTtYYE/eBgZptFx7O9yH0sCcUKXIwyPkjiTfWgg==
X-Received: by 2002:a7b:c20e:: with SMTP id x14mr4422320wmi.76.1603224220738; 
 Tue, 20 Oct 2020 13:03:40 -0700 (PDT)
Received: from [10.0.0.122] ([84.203.73.134])
 by smtp.googlemail.com with ESMTPSA id s125sm4133145wms.42.2020.10.20.13.03.39
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 20 Oct 2020 13:03:40 -0700 (PDT)
From: Pete Batard <pete@akeo.ie>
Subject: Re: GRUB 2.06 release
To: grub-devel@gnu.org
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200311104735.3kzh5pqtln5h5dxq@tomti.i.net-space.pl>
 <20200316164129.vd2ujvqim3bcnzjt@tomti.i.net-space.pl>
 <20200422102440.jtb2qmvw7zt6t42n@tomti.i.net-space.pl>
 <20200529120729.4qa7bonugkkuannp@tomti.i.net-space.pl>
 <20200729174643.mlv6ip6jcf4bpcde@tomti.i.net-space.pl>
 <1b09ca4d-af2a-ffc3-21e5-cf5ea21d8138@akeo.ie>
 <20201020190002.24mlo6bt5fiu5q5b@jak-t480s>
Message-ID: <fc1a1cbb-fd99-745a-7a7f-1bb28a94baec@akeo.ie>
Date: Tue, 20 Oct 2020 21:03:39 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
MIME-Version: 1.0
In-Reply-To: <20201020190002.24mlo6bt5fiu5q5b@jak-t480s>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e; envelope-from=pete@akeo.ie;
 helo=mail-wr1-x42e.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 20 Oct 2020 20:03:47 -0000

Hi Julian,

On 2020.10.20 20:00, Julian Andres Klode wrote:
> That's a misunderstanding, nobody would upgrade existing OS to 2.06, you
> can't just upgrade the entire bootloader in a stable OS.

We're talking about distro maintainers adding a GRUB bootloader for 
ISO/image boot. We're not talking about the case of GRUB usage with an 
installed OS.

In this case there's no upgrade to speak of. Which means that distro 
maintainers may tend to prefer a stable official dot release as their 
starting point.

> You'd only
> upgrade the latest in-development version and cherry-pick fixes to old
> releases.

Well, I'm not sure what you are trying to dispute here, but the fact is, 
ditros (right now I know of Unbuntu 20.10 and Rescuezilla, and I haven't 
really tried to look for them) are cherry picking the BootHole fixes and 
applying them to older dot releases, because there is no official dot 
release that integrates these fixes. And that *is* creating issues, no 
matter how you look at it.

>> This has the consequence of actually breaking BIOS boot for ISO -> USB
>> conversion utilities like Rufus (disclaimer: I am the author of Rufus),
>> since we need to provide a matching core.img during conversion, that doesn't
>> exist on the ISO, and obvioulsy the one we provide which was compiled around
>> the time of release does not include the BootHole fixes, and will therefore
>> typically fail with "symbol 'grub_calloc' not found".
> 
> I don't understand. Just compile a new one with the cherry-picks?

But that's the issue: Now I have to *guess* the cherry picks that these 
maintainers might have chosen, because, in the absence of an official 
release, it's a free for all with regards to what patches maintainers 
decide they want to apply on top of their base (which can generally be 
assumed to be a dot release). So it becomes a complete lottery. I can't 
go around hunting every distro to see what patches they cherry picked by 
their maintainers. And that's where having an official dot release 
helps, because distro maintainers will naturally migrate to the full 
patchset and there's no guessing involved.

? Sounds
> weird though, you need to keep core.img around for every possible ISO
> you want to build against?

Pretty much [1]. For the ISO -> USB conversion process, in non DD mode 
(and for BIOS mode), I need to provide a core.img, since that's not 
something that can be derived from the bootloader that's being used for 
optical boot, since, for one thing, it'd tend not to include the modules 
for MBR/GPT partition or FAT/NTFS file systems, which we need. So, to 
keep the application small as well as address the occasional distro 
maintainers having applied a custom patch on top of a dot release to do 
something specific for their distro, I have to go through a "detect GRUB 
version and locate a matching core.img on our server" in the Rufus 
application, so that BIOS mode can work.

And before someone states "Well, most of these ISOs should be ISOHybrid, 
so why don't you just write them in DD mode and avoid this whole mess?", 
you may want to spend some time looking on social media sites to find 
out how a non insignificant amount of Windows users are utterly 
bewildered with seeing either their USB drive "disappear" (on account of 
being converted to a file system that Windows cannot natively mount) or 
reduced to a couple MB (on account of only the ESP being reported by 
Windows) after writing it in DD mode, and ending up not running 
GNU/Linux as a result, because they believe that their media was not 
created properly. This is why Rufus, while giving the choice of writing 
in ISO or DD mode for ISOHybrid, recommends ISO mode as a default of 
people who don't know which one they should pick, as, notwithstanding of 
the BootHole issue, it usually just takes a small core.img download to 
get it working. But that means we needs a whole slew of core.img's to 
work with the various versions of GRUB that various ISOs may use, and 
the new BootHole vulnerability is throwing this whole matter into 
further disarray, as, with the lack of an official dot release that 
includes the BootHole fixes, maintainers have taken upon themselves to 
cherry pick some of these fixes and update "older" GRUB versions in a 
manner that makes then incompatible with the core.img we provide.

All in all, an official dot release with the BootHole fixes, *soon*, 
would avoid this whole mess as maintainers, a lot of which don't appear 
to be keen on working with an in-development source that they consider 
as "potentially unstable", would naturally upgrade to a dot release with 
the BootHole fixes if there was one. Hence my request to see if this can 
be sped up somewhat.

Regards,

/Pete

[1] https://github.com/pbatard/rufus-web/tree/gh-pages/files


