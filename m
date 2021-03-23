Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOfLn-0006fZ-Ss
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 07:37:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58804)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lOfLm-0006c9-30
 for grub-devel@gnu.org; Tue, 23 Mar 2021 07:37:30 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:56034)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lOfLk-0002bf-2v
 for grub-devel@gnu.org; Tue, 23 Mar 2021 07:37:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1616499445;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AEg4u1LM55mmw/TUgM7Y1klEuxaHh4lgkOP8X1cj33g=;
 b=B8hJs1B3Bigxr032YnSyPHoteAPz3sX7EYMw2fuIyrq+1RpyrRMkXk5KMliG/k/63fuJZk
 nAHYBl/WDcxewsKhrKNYehhLWqBsh9X80xhw05Vza4soMQodabXcr/c9B0jj7dujHrlXse
 f/+drqGMJttlbQK4p8vNmhlQnezy7yw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-339-2b7W25ipOaittCQ8onU4BA-1; Tue, 23 Mar 2021 07:37:23 -0400
X-MC-Unique: 2b7W25ipOaittCQ8onU4BA-1
Received: by mail-wr1-f71.google.com with SMTP id h5so969440wrr.17
 for <grub-devel@gnu.org>; Tue, 23 Mar 2021 04:37:22 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=AEg4u1LM55mmw/TUgM7Y1klEuxaHh4lgkOP8X1cj33g=;
 b=E0of2h3HsKmPTuWRRDBz6B94Fh1g3IhvcTRQShd66HRhsp4lJnR+cBREDEeg0DFJy8
 gGWv51ozPJ80PwYS5sjgZASjIG6E8pnRSCMMzS3FZNUTA68wd4PQ6QOlfAZw4UMeLioG
 rD2xMX3ZxrR88biijvL5gtLwf+NN6Ei2Iv0MZFgR50b90kOHR/DmhAXxGyy2xfquvoTU
 BnaPEhI66Mr0iPoAJL2MF89/21DN6O2XDHkeAEQtzXoa5krBkmT2GVNmJDrMyVXOR+Ec
 S1PB2ea3nQTlm/JMuGLm3RW0cUHJlixMLvsm7WjyvPw3jyAWNOOrgMU8nEtjv9WEOq6W
 euEw==
X-Gm-Message-State: AOAM532EI1Zc5Nnf0VsizRavttSUtH3t0qQolYC2LBgYPnNfsN5wh50B
 W+HsVhWre58TdjQLOyZMRYbVh7b3Rmr2ybOG1JlB9Dc3oq0sWW0WSDlim4nLUHve9QZ+Y6WiwRm
 3+N8q0ttofME=
X-Received: by 2002:a05:600c:4282:: with SMTP id
 v2mr2821534wmc.80.1616499441857; 
 Tue, 23 Mar 2021 04:37:21 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzXhF6lluohKJv+7PZGnOvnbgEEpSVgvxWq7e9ex4osYOs5i8khjAMxfh+lmwERY917wjEtEg==
X-Received: by 2002:a05:600c:4282:: with SMTP id
 v2mr2821512wmc.80.1616499441640; 
 Tue, 23 Mar 2021 04:37:21 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id e17sm26880952wra.65.2021.03.23.04.37.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 23 Mar 2021 04:37:21 -0700 (PDT)
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
To: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Colin Watson <cjwatson@debian.org>, Marco A Benatto <mbenatto@redhat.com>
References: <20210318113026.24963-1-mchang@suse.com>
 <20210322152000.ebheegnkkhpqa4d3@tomti.i.net-space.pl>
 <20210323041621.GA4480@mercury>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <000fc9a9-25cd-4d8c-5472-ac16358d888b@redhat.com>
Date: Tue, 23 Mar 2021 12:37:20 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.0
MIME-Version: 1.0
In-Reply-To: <20210323041621.GA4480@mercury>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 23 Mar 2021 11:37:30 -0000

On 3/23/21 5:16 AM, Michael Chang wrote

[snip]

> 
> Afterall, keeping existing running system to survive update (NOT new
> install) is really an important thing as many can't afford that to
> happen. If we can make it any better to reduce the cost please consider
> to do it. It doesn't conflict with the purpose to stop the short mbr gap
> support, given we all know the broken system can be avoided in the first
> place ...
>

My take on this is that we are conflating the need for distros to prevent an
update to break their users' existing installs, with a new GRUB release that
ships a set of CVE fixes (among other things).

I do agree that distros should avoid breaking users' installs, but don't think
that upstream should keep supporting the 63 sectors embedding are size forever
just to facilitate that. Otherwise it is a race to the bottom, since GRUB will
have to pile up workarounds and massage the code just to keep this constraint.

In the past, we posted other patches that we had been carrying for a long time
downstream (i.e: "kern: Make grub_error() more verbose" [0]) and were told it
couldn't be accepted due increasing the core.img size. It's really hard to add
new stuff by keeping this constraint, without having a lot of ifdefery in GRUB.

Also, most partitions tools have been aligning to a MiB boundary for quite some
time by now. So I don't believe is the correct trade-off for upstream to support
the 31 KiB embedding gap, in detriment of the 1 MiB case that's much more common.

Yes, it's a bummer to have to carry downstream patches (and we have a bunch in
our distro) just to support existing users. But it's up to each distro to decide
what's the proper action to take for their supported OS releases (e.g: rebase to
the latest 2.06 version with some patches, only backport security fixes, etc).

For this particular case, it might be better for distros to just revert commit
9e95f45ceee ("verifiers: Move verifiers API to kernel image") instead of making
it conditional for i386-pc, adding complexity to the GRUB upstream code IMO.

As mentioned, not every upstream change may work for all distros. For example,
we had to revert e346414725a ("templates: Disable the os-prober by default")
since otherwise users that don't have anything set in their /etc/default/grub
wouldn't have entries for other OS in their GRUB config file anymore.

[0]: https://lists.endsoftwarepatents.org/archive/html/grub-devel/2020-03/msg00053.html

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


