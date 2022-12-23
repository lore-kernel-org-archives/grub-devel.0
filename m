Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8cK9-0006GA-Jl
	for mharc-grub-devel@gnu.org; Fri, 23 Dec 2022 02:18:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p8cK8-0006E6-BV
 for grub-devel@gnu.org; Fri, 23 Dec 2022 02:18:32 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p8cK6-0007N9-1p
 for grub-devel@gnu.org; Fri, 23 Dec 2022 02:18:32 -0500
Received: by mail-pj1-x1031.google.com with SMTP id x3so4217388pjv.4
 for <grub-devel@gnu.org>; Thu, 22 Dec 2022 23:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/09G2VmMPea8cQTcxGZqf2ebX7EDv+00+S/IeRGuPtU=;
 b=IiOiLaLBcBnYnyi8sZr/zWN2bc2Ypuml9RFM9s+B5GK92rFPvOmE6UAF5zCSTPADP1
 eOyGPJsiRUWG2+Dey1P7ZtYdXKpdVZ56BAtDx3GaJNwofTT2v9NrIKvPtaPVAtjlQnYw
 Q265NEYiGFejAcKSCdwy90NYdnF/fj0GRjRM0Qs9bcQbErJ0caSAC3tS4l4ynLmcS+3B
 LrQfyuDuZZIoyB/AkM8PYbgTsMIvtNooIeDXFdsVpMaaGuVYWJ3eF9UK6LkatZiu5i7X
 Nh425yHKdpducAEloe1ROCPlrTp/DMzHK3WnVk26lpY8FDEzpzj2DVpm4z/LiM9iOO+g
 R66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=/09G2VmMPea8cQTcxGZqf2ebX7EDv+00+S/IeRGuPtU=;
 b=tF1VOwNvV9vCFXwDMlaLO6S99ffPW1SfUxDVhs/CmJC2EKsa2vcDiNNIt9T2zz5QLm
 zMF17XCeA/5HamHkHvBGjahD6f+WX1YI9pZcjZ9wesBOv6xUstyXbCrFR+upyoWbbtle
 zdz6SQTkHyiAsHUFUKfQN7J9oYpYWwzBNK1EDhBIz1Q89eLKZqkv0828SRbnTLeXM7C4
 G5rs/BTe1theTrQmaDJjjo9vSQUAE/5/MrkW6eYA61BIaMjUacBw6rVrMClKYoTUdWrv
 k1qtGcLEjNgekuJFAIlxZ9ZaKKVXrZz6wTi+b9AGSlVoabKQBYeXcMuApq6hRqODsmnh
 HrUA==
X-Gm-Message-State: AFqh2ko3WAiX9d3z1ln9ejlz6yoPnGJJ15yLZ0biwMXPxbY/xvK5TjMB
 qUOlWBz7UTS3uK0Ze+uq1ZQ=
X-Google-Smtp-Source: AMrXdXvQ/dp7rR4+oPNDS2sVd1L/8OKepKwGD/UKFNsZQ5E8fuTbemFeKFZSzpTI7gFyRXN5w2vNuQ==
X-Received: by 2002:a17:902:7282:b0:187:282d:6990 with SMTP id
 d2-20020a170902728200b00187282d6990mr8279951pll.28.1671779908170; 
 Thu, 22 Dec 2022 23:18:28 -0800 (PST)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 cp12-20020a170902e78c00b00187022627d7sm1712844plb.36.2022.12.22.23.18.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 22 Dec 2022 23:18:27 -0800 (PST)
Message-ID: <89d5fa09-8294-5493-1524-22f1c084eee9@gmail.com>
Date: Fri, 23 Dec 2022 15:18:22 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.6.1
Subject: Re: [RFC PATCH v3 0/1] kern/dl: Add module version check
To: Pete Batard <pete@akeo.ie>, grub-devel@gnu.org
Cc: development@efficientek.com, rharwood@redhat.com, scdbackup@gmx.net,
 didier@slint.fr, dkiper@net-space.pl
References: <7c0fa62f-89eb-cfb5-8e99-bd9661ef6912@gmail.com>
 <1f92f33b-61cd-599d-a0b2-aa9824925f01@akeo.ie>
Content-Language: en-US
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <1f92f33b-61cd-599d-a0b2-aa9824925f01@akeo.ie>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pj1-x1031.google.com
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-1.148, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 23 Dec 2022 07:18:32 -0000

Hi,

I think there are some misunderstandings.

This feature is implemented in kern/dl.c in core.img, which is UNDER 
YOUR CONTROL.

Let me analyze the worst case from your perspective:

1) Every distro is enforcing version check, even in BIOS mode.

2) Because this check is in kern/dl.c, there is no such code in any 
module (.mod) files. However, this modules are little fatter because 
they have version information (.modver section), which is harmless.

3) You can still build your own copy of core.img with this check 
disabled (or just revert this patch completely), then ship that core.img 
with Rufus.

4) Since there is no check in your core.img, it will load any module 
happily, regardless whether it has mismatched version information.

Therefore, there is no problem at all. The only thing you need to do is 
build your core.img with this patch reverted in the future. Then things 
will "work" as usual.

Let me analyze why I want to add version check to BIOS mode:

1) Because you can always remove this patch from your build for Rufus, 
there is no harm in having this patch in vanilla GRUB.

2) This patch can provide benefits to BIOS users, because it can 
diagnose improper installations. For example, user runs `grub-install 
/dev/sdb` to update GRUB but machine boot from `/dev/sda`.

So there are benefits without any harm, why not have it in BIOS mode?

By the way, I highly recommend you to test latest git GRUB (as a preview 
of upcoming 2.12 release) with Rufus and it will almost certainly break 
your existing Rufus build. e.g. use Rufus (with GRUB2.06) to process 
ISOs (with GRUB2.12); and the reverse, use Rufus (with GRUB2.12) to 
process ISOs (with GRUB2.06). You probably need to ship another bunch of 
core.img with Rufus.

Also, I'd also like to advice you to create a patchset/proposal, which 
make it easy to convert the bootcode in ISO to the bootcode in USB. I 
think you are expert in this area. If that patch finally got merged 
(e.g. before 2.12 release window), you life will be definitely easier 
because you are free from shipping another bunch of core.img. However, 
since I'm not a expert of this area, please point out if I said 
something wrong.

Best Regards,
Zhang Boyang


On 2022/12/23 02:16, Pete Batard wrote:
> I'm sorry but that's NO_GO for me.
> 
> This is a major step back from v2, where the check was never applicable 
> for BIOS and I believe I explained why a module check that can be 
> enforced for BIOS is going to create a major headache for end-users.
> 
> It seems pretty obvious that, if distro maintainers start to use 
> --enable-modver-check=enforce for UEFI they are also going to use the 
> same option for BIOS (because why should they use a different 
> compilation options if it applies for both?), and you *ARE* going to 
> leave Windows users stranded through them not trying to boot GRUB based 
> media because they will be forced to use DD to create a workable media 
> (even though, and this is the major point here, in the very vast 
> majority of cases there is not issue with mixing versions if you're on 
> the same major/minor base for GRUB), and consider that, because they 
> cannot see its content, or can only see the ESP, their media was not 
> properly created and is not worth trying to boot.
> 
> This is a *VERY REAL* problem, for which I have provided many examples 
> (see [1]), and could provide even more, which is why utilities like 
> Rufus try to steer away from using DD mode where possible.
> 
> However, if people can use --enable-modver-check=enforce for BIOS, then, 
> under the aim of solving one minor issue (that from looking the Google 
> links for "452: out of range pointer" seem to be a problem that is 
> mostly encountered in UEFI environments rather than BIOS, or at least is 
> not a BIOS-only issue, and therefore something that will be sorted out 
> for the majority of folks experiencing it *even* if 
> --enable-modver-check cannot apply for BIOS), you will be adding to an 
> already existing a major one, and you are going to leave people, and 
> especially Windows users who are trying to switch to Linux, stranded.
> 
> In short, GRUB would be doing a major disservice to its end users if it 
> is to allow module version checks to be enforceable for BIOS, and, 
> considering how there is little benefit in enforcing this in an 
> environment that cannot be secured in the first place, it's hard to see 
> a justification for what is essentially a *MAJOR* design regression from 
> the v2 of this patch. Or at the very least, a better approach is to 
> introduce it for UEFI only, then, once that has been integrated with 
> UEFI for a while, see if BIOS users are actually reporting issues due to 
> module version mismatch, and reconvene on whether we really want to 
> allow this check to also apply to BIOS.
> 
> Thus, in my view, the proper approach for the sake of the end users is 
> leave default BIOS boot behaviour as it currently stands, with no 
> warning and no possibility of failing the boot process on version 
> mismatch (because, and I am well placed to know, both from experience as 
> well as the feedback I get from Rufus users, that in the very vast 
> majority of cases, as long as you use modules and core.img based on the 
> same major+minor, there is no issue, and producing a warning that hints 
> that there may be is only going to be detrimental to the end user).
> 
> And, once again, I have to ask this mailing list to please try not to 
> consider issues only from a Linux/UNIX based maintainer's perspective, 
> but also consider them from the end-users who are actually going to be 
> creating GRUB based media on Windows, where using ISOHybrid as DD is far 
> from the panacea it's supposed to be.
> 
> Finally, if you are interested in seeing how end users actually struggle 
> with boot media and boot media creation, I *strongly* invite you to 
> spend some time on reddit, askubuntu, superuser and other end-user 
> places, where you should be able to validate that, as I have pointed 
> out, Windows end users really do struggle with ISOHybrdids that are 
> written in DD mode, which will hopefully help you reach the conclusion 
> that, if this v3 proposal gets integrated, it will cause more harm for 
> BIOS users than it will benefit them on account that distro maintainers 
> are bound to start using --enable-modver-check=enforce everywhere, if it 
> can apply to both BIOS and UEFI.
> 
> Regards,
> 
> /Pete
> 
> [1] https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00024.html
> 
> On 2022.12.22 16:38, Zhang Boyang wrote:
>> Hi,
>>
>> This is the V3 of my patch.
>>
>> V2 is at:
>> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00234.html
>>
>> V1 is at:
>> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00213.html
>>
>>
>> [ TD;LR ]
>>
>> 1) The check is always enforced when GRUB is locked down, i.e. modules 
>> will be refused to load if they have mismatched version
>>
>> 2) If built with "--disable-modver-check", modules can always be 
>> loaded even if they have mismatched version, and no message will be 
>> displayed.
>>
>> 3) If built with "--enable-modver-check=audit", modules can always be 
>> loaded even if they have mismatched version, but if mismatch is found, 
>> a warning message will be displayed. This is the default.
>>
>> 4) If built with "--enable-modver-check=enforce", the behavior is same 
>> as 1)
>>
>>
>> [ Why this patch is useful, even for BIOS boot ]
>>
>> Because it helps people diagnose broken (or improper) GRUB installations.
>>
>> For example, if you google "452: out of range pointer", you will got a 
>> lot of results in 2022. I think the most of them are related to 
>> mismatched modules. However, these problem are often not properly 
>> diagnosed because they disappear magically, e.g. update whole system 
>> (which triggers grub reinstall). There are several people even suspect 
>> there are problems with their hard disk / BIOS. However, the root 
>> cause is 052e6068be62 ("mm: When adding a region, merge with region 
>> after as well as before") changed the layout of `struct 
>> grub_mm_region`, which is both used in main program and 
>> "relocator.mod", so the module reads the wrong field and crashes GRUB. 
>> Please the commit did nothing wrong because there is no API/ABI 
>> compatibility guarantees in GRUB.
>>
>> If there are warning messages about mismatched modules, user will 
>> easily notice there are problems with their GRUB installation.
>>
>>
>> [ Why not enforce this check to prevent crashes ]
>>
>> As Glenn & Pete said, most mismatched modules isn't harmful. At most 
>> times, GRUB with mismatched modules can boot Linux happily, even if 
>> these modules come from another Linux distribution. This enables user 
>> to fix his/her GRUB installation without using a boot/rescue disk, 
>> because the user can boot the existing Linux using the existing (but 
>> improperly installed) GRUB.
>>
>>
>> [ Why warning can be disabled ]
>>
>> Some tools like Rufus relies on mismatched modules. Some advanced 
>> users also doesn't like redundant warnings for their existing 
>> known-to-work configurations.
>>
>> However, it's highly unrecommended to disable this warning.
>>
>>
>> [ Why this patch is a prerequisite for external signed module support ]
>>
>> Consider this scenario:
>>
>> 1) GRUB 2.XX is free of vulnerabilities
>>
>> 2) GRUB 2.YY is also free of vulnerabilities
>>
>> 3) So GRUB 2.XX shares same SBAT numbers with GRUB 2.YY, therefore 
>> SBAT can't help in version check
>>
>> 4) If there is no version check, it's possible to load GRUB 2.YY 
>> modules into GRUB 2.XX (and vice versa)
>>
>> 5) However, due to some changes in API or ABI, although unlikely, 
>> there is possibility that there are vulnerabilities when using GRUB 
>> 2.YY modules with GRUB 2.XX  (and vice versa)
>>
>> 6) So we must enforce version check to prevent this from happening
>>
>> However, because version string is only consisted of PACKAGE_VERSION, 
>> it must be unique for one given vendor (signer). For example, version 
>> string need to be different for Debian 10 and Debian 11 even they both 
>> use GRUB 2.06, and no two build in Debian 10 (or Debian 11) have same 
>> version string.
>>
>>
>> Best Regards,
>> Zhang Boyang
> 

