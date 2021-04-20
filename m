Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYv0a-0001sT-CJ
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 14:22:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34406)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lYv0P-0001re-GM
 for grub-devel@gnu.org; Tue, 20 Apr 2021 14:21:52 -0400
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333]:38698)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lYv0M-00006M-14
 for grub-devel@gnu.org; Tue, 20 Apr 2021 14:21:49 -0400
Received: by mail-ot1-x333.google.com with SMTP id
 e89-20020a9d01e20000b0290294134181aeso10855001ote.5
 for <grub-devel@gnu.org>; Tue, 20 Apr 2021 11:21:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=subject:to:references:from:message-id:date:user-agent:mime-version
 :in-reply-to:content-language:content-transfer-encoding;
 bh=ApC6yu6TWc3nlM5TgGa7dHqbUhdB1uSG+YofO56/R+s=;
 b=sHKQ+NQTXjXES8xldfZTASXfYS245xdPHNepp+rhhP0wGH5A/W5b/JXDTliDEXeg67
 y26CMAm1YlfFDVH+0JjRL9fYi2B8D4uBwFQ9kzLjRjeOoAa3A2nC4qku8lp2AvQ2aCss
 dNO/nDIR3F70+XyEMY0c4A+vWbJIm1sQmn9MtIBpV6QAyQq6LlxsRJcsWNUp7T3hr6DZ
 mOE9BCVDb2o/B08w6euHUUe4XUEqg3c1L+V1vsd0Z+EQJsPnReF/i5IzZD/sm+yDfJBO
 59+vt/GIy7WqPgYtY4sKdLvAmDDentktvR7HEkYqkJ2SUyBG8QuQ2OweGihvFFR8HNLs
 CceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=ApC6yu6TWc3nlM5TgGa7dHqbUhdB1uSG+YofO56/R+s=;
 b=Y7FY0hcgc04JJ9ULyc1dQ6ieJbJjh+WX4tTCX9LPfDUoGP8Avd4DHO/inF0Jzf8iLa
 NMCj4WyFHJ6q5jC6tIHZvLg0RTpdaO85icrLolvGWQCreggzF8hYOSyr4NwGxwLd3isC
 jsUBc8aPc/hk06c8EMta7FJ+eSX2yS4PZAK7ATlpRYOKZZpmCclYq2QgCIj5BEO5KNhV
 Tokre/k462MekhfSvYzW0ED4EvdgXrfQG3deKiLH4l9UFEy9ZtanTqLV+WBPvjQh7gIs
 sf+vdRluvfZhoEghaJVnTjyQ1jzXVM6zDe7E7NZFnftA/iVPce/9kqE1bYxmToTv8qwO
 FsDQ==
X-Gm-Message-State: AOAM530JuxKjU7lBMgM2ftCVOrti27Bk2f/+EzjUCG9GhZDbz3d7jnEj
 nEd6/ebeCUsAEcHDKUBibsWkIvL/0vE=
X-Google-Smtp-Source: ABdhPJzxbZNhBUKfbP0yYS6FB6Zk8nYOikJS73vIfLPGLP1sL8fu/wDAGfAev3nf0RmaJ0nAuol8UA==
X-Received: by 2002:a05:6830:1ad8:: with SMTP id
 r24mr565076otc.183.1618942901488; 
 Tue, 20 Apr 2021 11:21:41 -0700 (PDT)
Received: from [192.168.0.91] (cpe-70-94-157-206.satx.res.rr.com.
 [70.94.157.206])
 by smtp.gmail.com with ESMTPSA id g84sm4126406oia.45.2021.04.20.11.21.38
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 20 Apr 2021 11:21:40 -0700 (PDT)
Subject: Re: GRUB 2.06
To: grub-devel@gnu.org
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
 <ab89f445-2c34-436b-11a5-943f07046de1@slint.fr>
 <20210420135316.z5y4hukixhgkkp6w@tomti.i.net-space.pl>
 <3159d36f-be1c-5d8e-e5f5-3a1a5acac4a2@slint.fr>
 <CAJ0EP40uH3fWYDEj=PSLH8_9DNHfZ_yBDK8bfbXaerxTXei_5g@mail.gmail.com>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Message-ID: <2a2c6741-1762-6d0d-2438-fca86b1b33c7@gmail.com>
Date: Tue, 20 Apr 2021 13:21:34 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <CAJ0EP40uH3fWYDEj=PSLH8_9DNHfZ_yBDK8bfbXaerxTXei_5g@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::333;
 envelope-from=bruce.dubbs@gmail.com; helo=mail-ot1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 20 Apr 2021 18:21:56 -0000

On 4/20/21 12:50 PM, Mike Gilbert wrote:
> On Tue, Apr 20, 2021 at 1:34 PM Didier Spaier <didier@slint.fr> wrote:
>> So, it's hard to understand for many end users that:
>>
>> 1. The issue appeared after gcc-10 began to be used, well after the
>> release of grub 2.04.
>> 2. It has been fixed long ago.
>> 3. But for the fix to be effective one of these conditions should be met:
>> a. A new grub version has been released and is provided by the
>> distribution they use.
>> b. The distributon they use patches the source of GRUB 2.04 to bring the
>> fix.
>> c. The distribution they use provides a package build from a source
>> pulled from with the patch already committed.
>>
>> Unfortunately if none of these conditions is met many users tend
>> to blame GRUB instead of the distributions and go saying in fora "I'll
>> avoid to use GRUB, it's broken"
> 
> My 2 cents:
> 
> If a distro starts shipping a new version of GCC, they should really
> test their packages first and patch them as needed.
> 
> If an end user installs a new version of GCC manually, I would hope
> they are smart enough to know that it might break things.
> 
> If an end user builds GRUB manually, they are also responsible for
> applying any patches that are necessary for their toolchain.

And my two cents:

Actively maintained packages like GRUB should make releases more often 
than every 2-4 years.  GCC is on a schedule to produce stable releases 
twice a year.  GRUB should release new stable releases at least as often.

