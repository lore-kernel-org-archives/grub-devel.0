Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8l9o-0007zv-J6
	for mharc-grub-devel@gnu.org; Fri, 23 Dec 2022 11:44:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p8l9k-0007zb-Nv
 for grub-devel@gnu.org; Fri, 23 Dec 2022 11:44:25 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p8l9h-0008Kr-7R
 for grub-devel@gnu.org; Fri, 23 Dec 2022 11:44:23 -0500
Received: by mail-pl1-x633.google.com with SMTP id d3so5390366plr.10
 for <grub-devel@gnu.org>; Fri, 23 Dec 2022 08:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=0Z6DLNI3V573bBuzrQRDqAOl1vozUbn1yOhp/WZqEMM=;
 b=lTCAEC3qkUN60P3I+qGowlgOFjtsz2blTJhQoI5/KwkrT9Ak9yjn/aYXEXPdGesff2
 IJwKITsgVoXZaQAa8c8KpyWF0fy7P+WLcSwzoy1XlSQD0LQBcKEGSbjtFyDRHJc4GhFs
 ohx6rNeHcWosOpMlHXmn/5Hv/48+dC5ukeshcOHRPiTUKaqNtYi1s6omqBGUu2DnjI5d
 iEe0f7xZu8RoOIlICIevgN7r/Rb7kRt6f6+3uvIwlZVrY3aOgwon9BYl7PL87mRT0lBv
 y7J7IxB71rb0trsQ4kLfw4LMXqGxED3vplUt1p2hdemGh1E8bQXjE0MB4WzJqFh+AAvV
 Urww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=0Z6DLNI3V573bBuzrQRDqAOl1vozUbn1yOhp/WZqEMM=;
 b=yrmg1WvZz8E4lXFyCxmsqSNMTDl1ZNyzYR23dmK0U6blSObrTkLvJS/bVMwYmxnTwh
 OEX06XK9fnQ5Y7/PkFsdGmIFwHquimsLnRyazxQ0sBWgF9xZ0jfThnsKBCh+iSF+mxOv
 1r25OO6my0qJx19/nP7JeheYOBgkboNl6WAXNuUFXmK5zD7yPOFhQ7Q1hG4nQplIkOVj
 /iWcasFft+VkCBYk6hhpPFCa5gRMti5BmYEEDfwTgO0DKr9jJWRQjGGkGRDoWacoksRD
 Jd1wBUsg8oAo+sbRTszLAbDFoY2u6JIN9Qn/WwDchDu6E8I5G7KqcjeEKs2Mu+leLhsv
 n2YA==
X-Gm-Message-State: AFqh2kpPs7zXCph9Mx/fjQz7Qldlms7mdHa7wSrnd4lQ5Ivdyv9B/Dxb
 f8iTcCAsCxAOXh0w/P5p+gk=
X-Google-Smtp-Source: AMrXdXuuvUiCGpDOn7nk3W7jlQKwk/hcbjUDpRQaXBPAaW5mPpf1hvx+IYHW3pH3vUMAveUDLjm8ww==
X-Received: by 2002:a17:902:710f:b0:192:4ce1:13f0 with SMTP id
 a15-20020a170902710f00b001924ce113f0mr7705472pll.56.1671813859332; 
 Fri, 23 Dec 2022 08:44:19 -0800 (PST)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 p4-20020a170902e74400b00176dc67df44sm2619677plf.132.2022.12.23.08.44.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 23 Dec 2022 08:44:18 -0800 (PST)
Message-ID: <871969b8-cc0f-1014-cc49-dd632d09a8c9@gmail.com>
Date: Sat, 24 Dec 2022 00:44:13 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.6.1
Subject: Re: [RFC PATCH v3 0/1] kern/dl: Add module version check
Content-Language: en-US
To: Pete Batard <pete@akeo.ie>, grub-devel@gnu.org
Cc: development@efficientek.com, rharwood@redhat.com, scdbackup@gmx.net,
 didier@slint.fr, dkiper@net-space.pl
References: <7c0fa62f-89eb-cfb5-8e99-bd9661ef6912@gmail.com>
 <1f92f33b-61cd-599d-a0b2-aa9824925f01@akeo.ie>
 <89d5fa09-8294-5493-1524-22f1c084eee9@gmail.com>
 <c71412a1-bf61-06ed-c74a-a085d58f604f@akeo.ie>
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <c71412a1-bf61-06ed-c74a-a085d58f604f@akeo.ie>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pl1-x633.google.com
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
X-List-Received-Date: Fri, 23 Dec 2022 16:44:25 -0000

Hi,

On 2022/12/23 21:07, Pete Batard wrote:
> On 2022.12.23 07:18, Zhang Boyang wrote:
>> This feature is implemented in kern/dl.c in core.img, which is UNDER 
>> YOUR CONTROL.
>>
>> Let me analyze the worst case from your perspective:
>>
>> 1) Every distro is enforcing version check, even in BIOS mode.
>>
>> 2) Because this check is in kern/dl.c, there is no such code in any 
>> module (.mod) files. However, this modules are little fatter because 
>> they have version information (.modver section), which is harmless.
>>
>> 3) You can still build your own copy of core.img with this check 
>> disabled (or just revert this patch completely), then ship that 
>> core.img with Rufus.
>>
>> 4) Since there is no check in your core.img, it will load any module 
>> happily, regardless whether it has mismatched version information.
>>
>> Therefore, there is no problem at all. The only thing you need to do 
>> is build your core.img with this patch reverted in the future. Then 
>> things will "work" as usual.
> 
> I need to properly test this, but I think that should work, yes.
> 

I think the result will be OK. If so, it's good news for both of us.

> I should have looked a bit more closely at your proposal, because I 
> agree that it should address my concerns, though I do have a small worry 
> about the possibility of transitive checks in the future (i.e. modules 
> that perform their own loading of submodules for whatever reason, with a 
> version check being introduced there).
> 
> I'm not planning to try to hold your patch on that, but I sure hope that 
> transitive version checks never become a thing.

By the way, I'm planning to drop V3 and reuse V2 as the base of V4 (if 
Glenn's concerns is solved). So there will be no "enforce" for BIOS at 
all in V4, thus the "small worry" is eliminated. However, I will 
probably add sleep(100ms) to warning message. But don't worry, you can 
patch your own build like this

-      || grub_dl_check_version (mod, e)
+      || (1||grub_dl_check_version (mod, e))

to completely disable the check.

>> Let me analyze why I want to add version check to BIOS mode:
>>
>> 1) Because you can always remove this patch from your build for Rufus, 
>> there is no harm in having this patch in vanilla GRUB.
> 
> As long as the version check remains localised inside core.img, yes.
> 
>> 2) This patch can provide benefits to BIOS users, because it can 
>> diagnose improper installations. For example, user runs `grub-install 
>> /dev/sdb` to update GRUB but machine boot from `/dev/sda`.
>>
>> So there are benefits without any harm, why not have it in BIOS mode?
>>
>> By the way, I highly recommend you to test latest git GRUB (as a 
>> preview of upcoming 2.12 release) with Rufus and it will almost 
>> certainly break your existing Rufus build. e.g. use Rufus (with 
>> GRUB2.06) to process ISOs (with GRUB2.12); and the reverse, use Rufus 
>> (with GRUB2.12) to process ISOs (with GRUB2.06). You probably need to 
>> ship another bunch of core.img with Rufus.
> 

OK, That's great news.

> That's already been the case for previous releases, e.g. trying to use 
> core.img from 2.0(x) with 2.0(x-1) is usually asking for trouble, and I 
> do have a mechanism in place to address just that, where users don't 
> even need to update Rufus as we can always download a new 'core.img' 
> server from our repository. This is also the mechanism that helps us 
> address the rare case where distro maintainers have applied breaking 
> pacthes onto a dot release that affect core.img.
> 
> So, once distros start using GRUB 2.12 (because I need to be able to 
> validate the core.img I build against an actual image), I'll have a 
> core.img for GRUB 2.12 that users can automatically use in Rufus.
> 
> As I pointed out before, the main issue is that even when using the same 
> base version, and because GRUB releases are far and in-between, distro 
> maintainers cherry pick patches to apply on top of the dot release, and 
> (usually, which is the proper thing to do) suffix their version id, 
> which of course, would make a version check fail.
> 
> But we're still working with the same dot release base in Rufus always, 
> which is why the core.img replacement (barring a few exceptions) always 
> works.
> 

FYI, Ubuntu, Debian, and some other distros are likely to update their 
GRUB version (dot release) during life cycle, mostly because of secure 
boot related fixes. For example, 
https://tracker.debian.org/news/1352218/accepted-grub2-206-3deb10u1-source-into-oldstable-proposed-updates-oldstable-new-oldstable-proposed-updates/

Personally speaking, I guess the number of exceptions might be 
underestimated. Because most ISOs were using ISOLINUX instead of GRUB2 
in the past, and there seems a trend of replacing ISOLINUX with GRUB2. 
For example, Ubuntu 20.04 uses ISOLINUX and Ubuntu 20.10 uses GRUB2, so 
there is only 2 years of experience of using mismatched GRUB2 for 
Ubuntu. So I guess problem might arise when more and more distros switch 
to GRUB2. However, this is only a guess, and we both hope it's not true.

>> Also, I'd also like to advice you to create a patchset/proposal, which 
>> make it easy to convert the bootcode in ISO to the bootcode in USB.
> 
> I considered it a long time ago, but the main issue is that it would 
> only help with future GRUB based images, and not the many many current 
> ones I needed to support.
> 

May be the window of GRUB 2.12 is a good chance to change future. I 
really think Thomas's idea is a good start point.

> Thus, all it would accomplish then, is force me to have two different 
> methods of solving a problem, where one can most certainly do, and hope 
> that, in 10 years time (at best, because you bet some people will still 
> want to use 10-years old ISOs then, especially if they are booting old 
> BIOS-based computers) I *might* be able to remove one of them.
> 
> I hope you can appreciate how this approach makes very little sense then 
> when one method can accomplish all we need.
> 
> Plus, trying to reuse the files from El-Torito would be a major 
> challenge, as, even if we were to somehow force include part_msdos, 
> biosdisk, fat and ntfs always (which are completely unneeded for optical 
> boot) and recover them, we'd still need to alter the prefix directory, 
> and that resides in a part that is usually compressed.
> 
> So, the only viable alternative, would be to force optical media 
> creators to generate a core.img that can work for USB boot (which means 
> silent invocation of grub-mkimage behind the scenes), and have that 
> somehow find its way on the resulting ISO media.
> 
> All in all, these are fairly heavy alterations to the GRUB optical boot 
> generation process, especially again for people who (unlike what is the 
> case for our UEFI File System Transposition proposal), are not 
> guaranteed to care about ISOHybrid in the first place and will be 
> wondering why they are suddenly forced to cater for it (which I wouldn't 
> personally mind imposing on them, but I don't think it's the proper way 
> to go about it).
> 
> Thus, even today, the better solution in my view is to just have a 
> mechanism where we recompile and use our own core.img, with the modules 
> and prefix we need, especially as experience shows that, if using the 
> same dot release, this is seldom an issue.
> 
>> I think you are expert in this area. If that patch finally got merged 
>> (e.g. before 2.12 release window), you life will be definitely easier
> 
> Again, that would only potentially make my life easier in 10 years time, 
> at best (while still probably leaving users who are trying to use a 10 
> yo ISO image stranded then, if this is when I choose to remove the old 
> way of using our own core.img).
> 
> As with anything GRUB (and this is no criticism of the project), it 
> usually takes years for any new feature to make its way to the end 
> users, and I will need to support GRUB based images that have been 
> generated with older versions of GRUB for a long long time in Rufus.
> 
> In short, please be mindful not to apply the perspective of a Linux 
> distro maintainer (i.e. "We can just update to latest GRUB when we 
> release our new distro and use the new feature!") to a problem that must 
> encompass older GRUB versions along with newer ones.
> 
>> because you are free from shipping another bunch of core.img. However, 
>> since I'm not a expert of this area, please point out if I said 
>> something wrong.
> 
> I hope that what I've clarified above makes sense.
> 
> I'll be testing your proposal as soon as I get a chance, to validate 
> that there are no hidden gotchas for my usage scenario, but it will 
> probably be a few days. I'll report tot this list when I have done so.
> 
> Regards,
> 
> /Pete

Best Regards,
Zhang Boyang

