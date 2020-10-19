Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUY3g-0006AU-P1
	for mharc-grub-devel@gnu.org; Mon, 19 Oct 2020 12:30:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32838)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1kUY3d-000681-JD
 for grub-devel@gnu.org; Mon, 19 Oct 2020 12:30:50 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434]:33688)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1kUY3Z-0005Ni-QT
 for grub-devel@gnu.org; Mon, 19 Oct 2020 12:30:49 -0400
Received: by mail-wr1-x434.google.com with SMTP id b8so478364wrn.0
 for <grub-devel@gnu.org>; Mon, 19 Oct 2020 09:30:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=akeo-ie.20150623.gappssmtp.com; s=20150623;
 h=subject:to:references:from:message-id:date:user-agent:mime-version
 :in-reply-to:content-language:content-transfer-encoding;
 bh=OvDGCoP47qFGQ7AY+gagPCT0SBI/4tf/MELgSASdZNA=;
 b=XyfiJKv+G73BKTAPFNNBhnlsNqrtHzXcY8L9cEt+W4kFO/mR9UPWYqeXqJYf+eObP2
 eelt+HQDL40qF5f5ouAbpo9NgvOd7YGKsNAVSOkIxwsvOvbfAlC0Cpl6AxJ6J5oS9njF
 H85W2B6oejtRlBLppjM/8Zh7LxsnQfAWQzGdEkczxqUnw7OCjDAF/A4K8tRzHsT+91Pn
 orC42CcRYNci7Ge23oMfgKkdrTHvHXn3rHvli4SUKPFHCLxNHbmnmomcF2GWKBYqMgui
 UtcG4iQNjzbW9hYy4cUO9xaofeOLXH/33nZ7sc4i4ATlzAtOGL6Bjk3NUZiu4PsFS+Fp
 3z3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=OvDGCoP47qFGQ7AY+gagPCT0SBI/4tf/MELgSASdZNA=;
 b=dQGoVg7InRDbj4P88wGYI6XgXsd630OZWU2CjxG+yGpjtLzzSwsAx0TeCI4gPwqUM6
 8bhpNt0uYuFCjA91SBfKS0qqxsgWEggQX/+OHp/WMQsMStz7Go+iooR6q2RWsAIP9U+g
 AHpFA7YP6CybndcI9IhpHBHlJD/qPAnZa/F8UIYWmss0yQd9NCNxJZ6m9rOosXzRJJbE
 hMQ7YzX7HN++0Z6bODZhsE/SL2GzOp8kgmEdfdjXIJVvze1CRT5rOJuLaE8AUSuKUe35
 1hAdpHley5/KEwKlvJMHF7s1laAexRi4t3cxkUeYdnwgK4JVFWvYw08x0mW2pzMoEcX0
 0gew==
X-Gm-Message-State: AOAM530oACjn2QFl+dpCDCt/27w6fdkjOtkgs5DQgy2E9Sg3Vzi21HIv
 cksciZacWgPmvlMUQXNyELQmtJaMWYDhIfKQ
X-Google-Smtp-Source: ABdhPJyCnkocXCHnTcKG7t0qjWsS5NTL4f73Ni9bxWGr7YdIBbiDgY1uxYvihn5wEAg4U7oP/EQVQA==
X-Received: by 2002:adf:dd89:: with SMTP id x9mr58399wrl.284.1603125042787;
 Mon, 19 Oct 2020 09:30:42 -0700 (PDT)
Received: from [10.0.0.122] ([84.203.73.134])
 by smtp.googlemail.com with ESMTPSA id j13sm262088wru.86.2020.10.19.09.30.41
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 19 Oct 2020 09:30:41 -0700 (PDT)
Subject: Re: GRUB 2.06 release
To: grub-devel@gnu.org
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200311104735.3kzh5pqtln5h5dxq@tomti.i.net-space.pl>
 <20200316164129.vd2ujvqim3bcnzjt@tomti.i.net-space.pl>
 <20200422102440.jtb2qmvw7zt6t42n@tomti.i.net-space.pl>
 <20200529120729.4qa7bonugkkuannp@tomti.i.net-space.pl>
 <20200729174643.mlv6ip6jcf4bpcde@tomti.i.net-space.pl>
From: Pete Batard <pete@akeo.ie>
Message-ID: <1b09ca4d-af2a-ffc3-21e5-cf5ea21d8138@akeo.ie>
Date: Mon, 19 Oct 2020 17:30:41 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
MIME-Version: 1.0
In-Reply-To: <20200729174643.mlv6ip6jcf4bpcde@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434; envelope-from=pete@akeo.ie;
 helo=mail-wr1-x434.google.com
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
X-List-Received-Date: Mon, 19 Oct 2020 16:30:51 -0000

Hi Daniel,

On 2020.07.29 18:46, Daniel Kiper wrote:
> I think this link [1] will explain my long absence... Sorry about that.
> 
> I am going to go back to GRUB work next week. I will triage all the patches
> and take all (obvious) fixes. Then I will release rc1 ASAP... All new features
> will be taken after 2.06 release.
> 
> Daniel
> 
> [1] https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00034.html

Just wanted to mention that the 2.06 release (btw, is GRUB jumping 
straight from 2.04 [1] to 2.06 then?) delay with the BootHole fixes is 
starting to create some issues as folks (e.g. Rescuezilla) have started 
to take upon themselves to cherry pick from the BootHole patches and 
apply them to things like GRUB 2.02, instead of simply upgrading to a 
new official release, that would include these fixes.

This has the consequence of actually breaking BIOS boot for ISO -> USB 
conversion utilities like Rufus (disclaimer: I am the author of Rufus), 
since we need to provide a matching core.img during conversion, that 
doesn't exist on the ISO, and obvioulsy the one we provide which was 
compiled around the time of release does not include the BootHole fixes, 
and will therefore typically fail with "symbol 'grub_calloc' not found".

The end result is that, unless we go through a costly rebuild of all our 
core.img's, with custom patches applied, which will of course break the 
ability for users to validate that these binaries match the official 
GRUB source, we're going to see more and more breakage as downstream 
GRUB users are taking it upon themselves to craft their own custom 
version in the absence of an official release with the BootHole fixes.

I would therefore like to raise the URGENCY of having a 2.06 release 
sooner rather than later, that includes the BootHole fixes. As a matter 
of fact, I would suggest that, as soon as a set of vulnerability like 
BootHole has been uncovered, all other work should be put on hold until 
a formal release has been issued that addresses it, as it becomes more 
and more damaging to let too much time pass, by trying to fold it into 
the next planned release.

Of course, I am also well aware that workload is the main delaying 
constraint, but I would urge you to consider issuing an out-of-band 
release as soon as a vulnerability like BootHole has been discovered, 
even if it's just to address that specific vulnerability, as not doing 
so in a timely manner effectively creates compounded issues.

Thank you,

/Pete

[1] https://ftp.gnu.org/gnu/grub/

