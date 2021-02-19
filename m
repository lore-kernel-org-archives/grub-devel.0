Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCzJJ-000770-Ev
	for mharc-grub-devel@gnu.org; Fri, 19 Feb 2021 01:30:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41890)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1lCzJH-00076q-Kz
 for grub-devel@gnu.org; Fri, 19 Feb 2021 01:30:39 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b]:44604)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1lCzJF-0006sB-8l
 for grub-devel@gnu.org; Fri, 19 Feb 2021 01:30:39 -0500
Received: by mail-pg1-x52b.google.com with SMTP id a4so3024249pgc.11
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 22:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:in-reply-to:references:date:message-id
 :mime-version; bh=DFr+Yy3D2YkYEBPGceqOFWoaCVA6Nykf2F0RW7W/O90=;
 b=SfTOmfsXCGY3Z3B3xilJxU740jdHPbzD6hFacjsNTx7GlGNDuVZGoHtQEZBdsNiLsk
 MSi7TkUKrMy3urmkUbu3SySC6/JkOtNhoSx1EMRUoEaS9BVgj+RQTmiOsH48HcZUPMlU
 WeqVNXfX0Edt6w+3ZzSUp/39GYws/IW1hGrzY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=DFr+Yy3D2YkYEBPGceqOFWoaCVA6Nykf2F0RW7W/O90=;
 b=N29X/rMGpdpNfwkHAYCrMQvoTxeJo2Dr3/a0W9Gz0GnxNtIl2YV2pMsp6Fa/UrQ0kL
 ga89bMpzR5FSzg2VL0MVmq7COvRE+rsGuFIoPhzlsUNfHYisLNXf4NzfWdqczDjThzCS
 46mjcVQUuEPHirDDoWJPBV7LMwaFjWRsan3gYEAPefelMMSCoCS3xLQZY+Logc8C3YAl
 bKm10FIxZG0lWRlCa4T1n71eEFZgtHcupJJtMlOESs+e0FzNfD9BP60U12N6Dvz0RZIv
 MPn1HdvZ80l3inyzm/uQ8SrGnSEWXSJIuDcahC12/iVgPCif/9yK2HWebA4qyBqEx7of
 g6FA==
X-Gm-Message-State: AOAM532aQITKp0C+ERA0GEmwkYNm6iTrNJnRtez3jSHTBFt/s1n6I4wP
 9rcS554yq40ZftFULwtRZM/EoA==
X-Google-Smtp-Source: ABdhPJzqXybbemmJEg0GvV4xqiVFCNZbHk0aw8UpuXBeR5d1gU2yeT/RwQspnD9JNYUTfbu+2TKYOw==
X-Received: by 2002:a63:5705:: with SMTP id l5mr2540663pgb.223.1613716235283; 
 Thu, 18 Feb 2021 22:30:35 -0800 (PST)
Received: from localhost
 (2001-44b8-1113-6700-a6e9-64b3-4251-3582.static.ipv6.internode.on.net.
 [2001:44b8:1113:6700:a6e9:64b3:4251:3582])
 by smtp.gmail.com with ESMTPSA id z2sm8150716pfa.121.2021.02.18.22.30.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 22:30:34 -0800 (PST)
From: Daniel Axtens <dja@axtens.net>
To: development@efficientek.com
Cc: Eli Schwartz <eschwartz@archlinux.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: RFC: Grub project management
In-Reply-To: <20210218192238.7d2adb06@crass-HP-ZBook-15-G2>
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
 <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
 <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
 <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>
 <87sg5zcq3j.fsf@dja-thinkpad.axtens.net>
 <20210218192238.7d2adb06@crass-HP-ZBook-15-G2>
Date: Fri, 19 Feb 2021 17:30:31 +1100
Message-ID: <87eehcpo1k.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 19 Feb 2021 06:30:40 -0000

Glenn Washburn <development@efficientek.com> writes:

> On Sun, 14 Feb 2021 13:58:40 +1100
> Daniel Axtens <dja@axtens.net> wrote:
>
>> > Reading more about patchwork, it seems to have its own set of
>> > issues, partly revolving around using a mailing list of development
>> > as we do. see: https://lwn.net/Articles/773456/
>> 
>> I'm a patchwork maintainer, happy to discuss how Patchwork might be
>> helpful. It certainly isn't perfect (and alternatives like patchew and
>> the freedesktop.org fork of patchwork should be seriously considered)
>> but it certainly could be part of a solution.
>
> That's great. I'm thinking it would be better to use somebody else's
> infrastructure instead of maintaining our own, like maintaining our own
> patchwork server. I'm a little surprised that there's not a centralized
> multiproject patchwork server with lots of projects that use MLs for
> sending patches. Or have I just not seen it?

patchwork.kernel.org
patchwork.ozlabs.org
would be the two big deployments


> Although, having a patchwork maintainer in the community might make
> maintaining our own infrastructure less costly.

Not as much as you might thing, unfortunately.

>> It doesn't directly host CI, but provides some API access that can be
>> used to drive CI. The snowpatch project provides a link to Jenkins,
>> although Jenkins comes with its own set of problems.
>>
>> A nice thing about all of upstream patchwork/FDO patchwork/patchew is
>> that they can all be bolted on to the existing ML and be used as much
>> or as little as desired.
>
> That's great, but we're still maintaining the infrastructure. But maybe
> we've got people in our community that are willing to contribute those
> resources.

Neither of the multiproject patchworks have builtin CI infrastructure,
unfortunately.


>> Another option, and something I have been considering but so far have
>> lacked the time to do, is to set up something like one of the various
>> bots that lurks on the linux kernel mailing lists and builds and tests
>> patches without a web interface - just posting the results back to the
>> ML as a reply. This could be done without any buy-in from maintainers.
>
> I think having automated building/testing of patches would be great.
> And the bot could reply to the first email in the patch thread with
> success/failure and some links to logs or other artifacts. I don't
> really like the custom solution aspect cause that's more overall
> maintenance. This is why I like the potential of the sourcehut
> suggestion.

Fair.

Kind regards,
Daniel

>
> Glenn

