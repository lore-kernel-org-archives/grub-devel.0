Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJiKM-0008Mr-KT
	for mharc-grub-devel@gnu.org; Wed, 12 Jul 2023 18:28:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1qJiKK-0008Mi-Cj
 for grub-devel@gnu.org; Wed, 12 Jul 2023 18:28:52 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1qJiKG-0001yR-Sx
 for grub-devel@gnu.org; Wed, 12 Jul 2023 18:28:51 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3142a9ff6d8so146348f8f.3
 for <grub-devel@gnu.org>; Wed, 12 Jul 2023 15:28:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=akeo.ie; s=google; t=1689200926; x=1691792926;
 h=content-transfer-encoding:in-reply-to:from:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=T9Ff7KwZoeqjJHGGjzu07zMLk0vASMhqGJdZm0mSZ94=;
 b=WydcsoK/Gd9Fjv+BpTNu9uP/8IL0iLoMvOjM+dple1uU9yZvWzgxgKpR36SaIy/wOV
 zKM5d9v19PAE5ebfLTzBE6drQNzQ2E8jBDMElQv7A/fJWolICdaqU35io7PRR/ygkMz6
 x8QmShnzQKoWQ7j5fEOMlam0HRT+Z9cxqLA10=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689200926; x=1691792926;
 h=content-transfer-encoding:in-reply-to:from:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=T9Ff7KwZoeqjJHGGjzu07zMLk0vASMhqGJdZm0mSZ94=;
 b=DGBsFPzl0qaiSnriZmHGRLrm+yKHcg0eB9JtsMkYdnzivdKRYbGb/x4UN7Fz4GoeR2
 BMJg2LRp/Tz2V81VitWFycwmN1tjquB55d7polt4yL1gmB8W8m+jeo9RP6zAzfRsZKba
 SXKd4+prRGAAhtzP/0xIDW8ep/g+x4UkTGBjDrIQNwpO0h7QsXEVzdfIeA0w5hYWNtky
 s2laIjZf26brOK6onwfNjiVRQh0E621BMGYgQBthmiTtz6z2GY3JAN+OJY62wAv8d3n8
 UxY2tn3xUMfJDxjc6PxJrOI28Fz5eRjBhC6cuNqkBr/0YIyVpNh0/botNAjKu0ugyPsU
 UzMQ==
X-Gm-Message-State: ABy/qLa1I+FPrfsI6VHoV0PVUZf+Q3k/7DnRibB+5abUPYYu6WqqHuFU
 ki7uJvT31Cw1Vue/6bIyKmHqLlBeWnDYC/Jq51vWZQ==
X-Google-Smtp-Source: APBJJlGtN4jx4KoEDRS+APRVoqAnAfgZEsEQUbTuAtxGVTpGNd8Zpm0MsVPKJCOqGdnQKtxxQXx/MQ==
X-Received: by 2002:adf:d846:0:b0:314:336e:d4d8 with SMTP id
 k6-20020adfd846000000b00314336ed4d8mr21435373wrl.8.1689200925713; 
 Wed, 12 Jul 2023 15:28:45 -0700 (PDT)
Received: from ?IPV6:2a01:e0a:862:e340:d66:432d:c7b3:bf4d?
 ([2a01:e0a:862:e340:d66:432d:c7b3:bf4d])
 by smtp.googlemail.com with ESMTPSA id
 v16-20020a5d6110000000b003063db8f45bsm6168792wrt.23.2023.07.12.15.28.45
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 12 Jul 2023 15:28:45 -0700 (PDT)
Message-ID: <3f1c09dc-1df9-90a6-fbfc-a1ce0d8e02ae@akeo.ie>
Date: Thu, 13 Jul 2023 00:28:44 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.13.0
Subject: Re: GRUB 2.12~rc1 released
Content-Language: fr
To: grub-devel@gnu.org
References: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
From: Pete Batard <pete@akeo.ie>
In-Reply-To: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429; envelope-from=pete@akeo.ie;
 helo=mail-wr1-x429.google.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.11,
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
X-List-Received-Date: Wed, 12 Jul 2023 22:28:53 -0000

Hi Daniel,

Thanks for the long awaited 2.12~rc1.

As I have mentioned in the past, and I feel need to mention again on 
account that it continues causes real-life grievances for downstream 
GRUB end users and especially people trying to install Linux, the formal 
GRUB 2.12 release cannot come soon enough, as the lack of timely GRUB 
releases combined with Linux distro maintainers taking it upon 
themselves to cherry pick post 2.06 commits, has recently been creating 
and continues to create major headaches for, among others, Ubuntu and 
Fedora users [1].

Thus, in part because of the above, I have been eager to test 2.12~rc1.

However, I'm afraid I have to report a potential build error, that can 
happen on a fully up to date Debian 11.7 system set up with the default 
packages, whereas compiling 2.06 with the same options on the same 
system works fine.

Basically, after extracting the tarball, if one uses:

./autogen.sh
./configure --disable-nls --enable-boot-time
make

to build GRUB, then the build might ultimately fails with:

----------------------------------------------------------------------
(...)
mv syminfo.lst.new syminfo.lst
cat syminfo.lst | sort | mawk -f ./genmoddep.awk > moddep.lst || (rm -f 
moddep.lst; exit 1)
mawk: ./genmoddep.awk: line 106: function asorti never defined
make[3]: *** [Makefile:51274: moddep.lst] Error 1
make[3]: Leaving directory '/usr/src/grub-2.12~rc1/grub-core'
make[2]: *** [Makefile:28853: all] Error 2
make[2]: Leaving directory '/usr/src/grub-2.12~rc1/grub-core'
make[1]: *** [Makefile:12127: all-recursive] Error 1
make[1]: Leaving directory '/usr/src/grub-2.12~rc1'
make: *** [Makefile:3954: all] Error 2
----------------------------------------------------------------------

My investigation indicates that, this has to do with the default awk 
being provided by Debian 11.7 being 'mawk' rather than 'gawk':

----------------------------------------------------------------------
# awk -W version
mawk 1.3.4 20200120
Copyright 2008-2019,2020, Thomas E. Dickey
Copyright 1991-1996,2014, Michael D. Brennan
----------------------------------------------------------------------

Now, this issue can solved by installing gawk and reconfiguring, as the 
build then completes successfully, with 'awk -W version' reporting:

----------------------------------------------------------------------
# awk -W version
GNU Awk 5.1.0, API: 3.0 (GNU MPFR 4.1.0, GNU MP 6.2.1)
Copyright (C) 1989, 1991-2020 Free Software Foundation.
----------------------------------------------------------------------

In other words, I am not sure how much GRUB 2.12 wants to be friendlier 
towards non gawk users, but, considering that the error I mentioned 
above can happen on a relatively recent Debian system, maybe a test for 
'asorti()' during configure or the use of an 'asorti()' equivalent, that 
will work for now gawk users, warrants being looked into.

Regards,

/Pete

[1] https://github.com/pbatard/rufus/issues/2243

On 2023.07.10 18:35, Daniel Kiper wrote:
> Hi all,
> 
> The GRUB maintainers are proud to announce the GRUB 2.12~rc1 that has been just released.
> 
> We would like to thank all the people who have contributed to the project.
> 
> The tarball is available at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.xz
> and its signature at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.xz.sig
> 
> Release is signed with the following fingerprint:
>    BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166
> 
> It's also available as a signed grub-2.12-rc1 tag in official git repository.
> 
> If you do not have xz support alternatively you may consider file
> https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.gz and its signature at
> https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.gz.sig
> 
> If you want a binary version for Windows (i386-pc, i386-efi and x86_64-efi
> flavors) it is available under https://alpha.gnu.org/gnu/grub/grub-2.12~rc1-for-windows.zip
> and its signature at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1-for-windows.zip.sig
> 
> Translators can use http://alpha.gnu.org/pub/gnu/grub/grub-2.12~rc1.pot for translation.
> The pot signature is available at http://alpha.gnu.org/pub/gnu/grub/grub-2.12~rc1.pot.sig
> 
> Please test this release candidate. If we do not spot major issues we are going
> to release 2.12 in a month or so.
> 
> In the meantime we will be looking mostly at the patches fixing tests and
> documentation posted on grub-devel up until now. If time allows we will also be
> looking at the patches which introduces new interesting features which should be
> merged after 2.12 official release.
> 
> Daniel
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


