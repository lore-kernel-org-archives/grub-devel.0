Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nyYg3-0002O2-CN
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 08:51:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41408)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1nyYfs-00028D-Lz
 for grub-devel@gnu.org; Tue, 07 Jun 2022 08:51:09 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436]:42753)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1nyYfp-0006Vu-8n
 for grub-devel@gnu.org; Tue, 07 Jun 2022 08:51:08 -0400
Received: by mail-wr1-x436.google.com with SMTP id s1so929891wra.9
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 05:51:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akeo.ie; s=google;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :references:from:in-reply-to:content-transfer-encoding;
 bh=9atpfhZQCAiR27sw6G7rw+EGmVUPzF0kypggkoh3HMA=;
 b=DSPnJWtIcZ7S6YCl/DltBmGpNNmPPOELcgex386hyx61fSeeDFjmtSsX4plXSDng9S
 IBvajQuLKGKkL4iWRmPqfdZCEtnG0OELSVKZuH/y6Y6ryLdfs6HsT3uZ5TxWZJoDOYIo
 K7Fxwf0TpSb4X1LTEY2VHQWYMYrQOBlex4B7U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=9atpfhZQCAiR27sw6G7rw+EGmVUPzF0kypggkoh3HMA=;
 b=ATq2XBKNODd8ysnzCcJWbZnpTMTwd7d9pYzAgs7gM3LYH34nB2hSe+1JjWDUT19G9+
 +mnLTDp8ajxf7PoXS9UBLMJvf5L2RKu7k27AMeWKVYj63XKup6f1YGuXKS9etAeIXPf1
 4KB8xMPlbYydPOTjE4SkrytN20YRFhgYfzjXUWI3nXkzMYLuvQcjbkX3UTJ5N5bPeNqE
 fwi1dx6ipnlZQltICpHjxzre+csurhc2vxHUHVKDvZfQGdLUBad14+9JsHzjn9WspYPl
 wXofTuTFu2VVOek8q0Y61mMZhPgTPOB7X0zt9v9grN1z9pybQzNwdW4KPw9p6uSsTOKD
 QYeg==
X-Gm-Message-State: AOAM531+7W8BFydvGopMoY+DirMYIKY+YFLzKzaYnvzPzyP0oVZedpl9
 oAEHmyELS0zHB1dpS/PTwWevtQ==
X-Google-Smtp-Source: ABdhPJwDPJa1S2VV+/hWrlbLZtjJ9lav2uVxc9qoPbxM98me0vlhU/obtV5Lpg2R4WCBXJSWeeux4g==
X-Received: by 2002:a05:6000:1c02:b0:218:42ab:281f with SMTP id
 ba2-20020a0560001c0200b0021842ab281fmr8992425wrb.607.1654606262374; 
 Tue, 07 Jun 2022 05:51:02 -0700 (PDT)
Received: from [10.0.0.104] (ip-84-203-61-41.broadband.digiweb.ie.
 [84.203.61.41]) by smtp.googlemail.com with ESMTPSA id
 v19-20020a1cf713000000b0039c18d3fe27sm19331379wmh.19.2022.06.07.05.51.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 07 Jun 2022 05:51:02 -0700 (PDT)
Message-ID: <aa2cb4e1-8668-f541-a50a-cf7886ccd73c@akeo.ie>
Date: Tue, 7 Jun 2022 13:51:00 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.1
Subject: Re: [PATCH 0/3] Add support for EFI file system transposition
Content-Language: en-GB
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
References: <20220606165034.811-1-pete@akeo.ie>
 <30272373018747682526@scdbackup.webframe.org>
From: Pete Batard <pete@akeo.ie>
In-Reply-To: <30272373018747682526@scdbackup.webframe.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::436; envelope-from=pete@akeo.ie;
 helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Jun 2022 12:51:09 -0000

Hi Thomas. Thanks for replying.

On 2022.06.07 08:16, Thomas Schmitt wrote:
>> we will point out that we consider it
>> should really be the job of xorriso, rather than grub-mkrescue, to
>> accomplish this duplication (hence why I am CC'ing Thomas), but we don't
>> know the technical difficulties that result from trying to map back the
>> content of a FAT image back onto the ISO9660 structure.
> 
> xorriso would have to learn to unpack FAT filesystems. But FAT is not
> really the topic of xorriso.
> Given that the FAT filesystem is freshly composed by grub-mkrescue from a
> readily prepared file tree on disk, i deem it more straightforward that
> grub-mkrescue simply tells xorriso to put this tree into the ISO.

I agree that, in the case of grub-mkrescue, not having FAT unpacking in 
xorriso is not a major problem because we can easily sort it out.

My concern however lies with usage of xorriso outside the context of 
grub-mkrescue (so maybe part of this discussion is off-topic), where 
folks are going to be creating non GRUB based EFI ISOHybrid boot media, 
and use an efi.img as part of it on account that they've seen other 
projects do it, without realizing that they too should duplicate the 
efi.img content.

One example I have in mind is Solus, which is Syslinux based (or at 
least was Syslinux based last time I checked) with an efi.img based 
ISOHybrid, and where what we're doing for GRUB won't help.

So I do feel that xorriso will have to bite the bullet eventually and 
make sure that it unpacks the content of efi.img on its own.

Now, if you do agree with this general idea, then I *may* send you a 
patch, since I'm doing something similar in Rufus [1] (precisely on 
account that xorriso is not unpacking the content onto the ISO9660 file 
system structure, and I have to compensate for it). If I do that 
however, I should point out that this code will be based primarily on 
Syslinux's libfat [2] and also that, since it'll probably be a while 
before I do, we're still going to need that GRUB patch in the interim...

> Either implicitely by having it in iso9660_dir (as patch [2/3] proposes)
> or explicitely by a pathspec (like /efi=...temporary.disk.path...).
> In the latter case the temporary disk file tree has to survive until the
> xorriso run is finished.

I guess I'll let the GRUB project maintainers decide which of these 2 
approach they like best. I can amend my patchset if needed.

Regards,

/Pete

[1] 
https://github.com/pbatard/rufus/blob/746f91acc769b2b5b4ad44a31a1aa70e5619ae57/src/iso.c#L1531-L1663
[2] https://github.com/pbatard/rufus/tree/master/src/syslinux/libfat

