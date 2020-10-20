Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUxu2-0007J4-Nj
	for mharc-grub-devel@gnu.org; Tue, 20 Oct 2020 16:06:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49294)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1kUxtx-0007GG-Oy
 for grub-devel@gnu.org; Tue, 20 Oct 2020 16:06:34 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d]:46250)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1kUxtt-0004kk-J2
 for grub-devel@gnu.org; Tue, 20 Oct 2020 16:06:33 -0400
Received: by mail-wr1-x42d.google.com with SMTP id n6so3958722wrm.13
 for <grub-devel@gnu.org>; Tue, 20 Oct 2020 13:06:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=akeo-ie.20150623.gappssmtp.com; s=20150623;
 h=subject:to:references:from:message-id:date:user-agent:mime-version
 :in-reply-to:content-language:content-transfer-encoding;
 bh=jQORH6cL6vzsOP11cCkJAS27PdWmwqTOvim4FrZWEFU=;
 b=mMJDddFW55tfA60bt45dxI2ALtakIHalhKRzwAkvP2QHCk/5qEHigCQ//6pB+SIk79
 ozs7qbYI46Hj7NZmdgrvAha2sXrsPjrr8jA7IulSfcdMSozTzxHKT5liAzIx5OuUcFwH
 VT08rnzRW2PE2HX0M33sVAUMylfBAPar0kl3gtE8timY8LUps2wn47dULEAHgT83wUSk
 qzBPJUADd1WSjn0ueApMzmFSuLUyUA3WCV8nUuh91sX37fdMDrjcW+HfaCL9FBmT45wl
 Dei+buAdBFrYdi8bjgW0YjCTMHufUfjZrYgiCf27Ft9Spa4V+mch59qpt9Yngr8eP70t
 mZ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=jQORH6cL6vzsOP11cCkJAS27PdWmwqTOvim4FrZWEFU=;
 b=QwosXN08loxaIj9h2taDsdJZibfaf2W1o50n0f/gQnY1P7I/Di086Cz25jR2RnOlzD
 gk/yzmbBnSWZ64G1IzfWbLQgQ/dTaxmPEtdzC7nTnRH9DIBRBm43BSzNLx/e2+Fp45nA
 Zo3c/e8MMuVOuebHyS5JQnSAd7Jx/lCo1HGQBepzGOwYcPN76NacfweOZKm6FHRcfqUu
 sUsG5df1rNpUWscNT6H2qfR/CertN5CXhG1IsBWmIHVrktuE7ekhuubzm1VjLPeZq+bf
 fGY3mc3DukgCCraHGiVABqNAHGyf/K/giwPF3pnk3hqYiSWz14TjenXWIjcz1tlbp9CW
 CPhw==
X-Gm-Message-State: AOAM532di/VC54qioDYYFbXF3dKL/AFPSqwZaK16fXO1d0oqgyhASCUg
 FBrOM9NsROGsdfgZB2NfbMtlNEbljUnEL5Lx
X-Google-Smtp-Source: ABdhPJwoJfGjcVPnwik1LVWQMkYwrIkW8HFObbBrLI7Im2k4lv2aLqp4axaozCoEMjV+KR0Tbq4rAA==
X-Received: by 2002:adf:fe81:: with SMTP id l1mr101904wrr.11.1603224387677;
 Tue, 20 Oct 2020 13:06:27 -0700 (PDT)
Received: from [10.0.0.122] ([84.203.73.134])
 by smtp.googlemail.com with ESMTPSA id d4sm4406467wrp.47.2020.10.20.13.06.26
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 20 Oct 2020 13:06:26 -0700 (PDT)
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
 <d9b199e3-e2ae-3e32-935c-61749f869900@archlinux.org>
From: Pete Batard <pete@akeo.ie>
Message-ID: <173f5440-e3f4-91df-0ddc-41c883bff41d@akeo.ie>
Date: Tue, 20 Oct 2020 21:06:26 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
MIME-Version: 1.0
In-Reply-To: <d9b199e3-e2ae-3e32-935c-61749f869900@archlinux.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d; envelope-from=pete@akeo.ie;
 helo=mail-wr1-x42d.google.com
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
X-List-Received-Date: Tue, 20 Oct 2020 20:06:34 -0000

Hi Eli,

On 2020.10.20 20:12, Eli Schwartz wrote:
> I'd like to instead propose a third option though. grub could benefit
> from a policy to fork off maintenance branches for CVE fixes, and all
> distros would upgrade to 2.04.1 (or 2.02.1), then later on a couple of
> rolling release distros would upgrade to 2.06 once it is released.

That sounds like a good alternative too.

Major vulnerabilities such as BootHole need to see some kind of 
"emergency" release(s) that focuses solely on addressing them. Whether 
it's a 2.04.1 or a fast tracking of 2.06 (and then moving the non 
vulnerability related work into a new 2.07) is up to the maintainers, as 
it's really the delay of seeing any kind of official release with the 
vulnerability fixed that is a problem.

Of course, this is easier said than done, but, to be honest, I don't 
think the apparent decision (at least that's how it looks from an 
outside perspective) of trying to fold BootHole fixes into the 2.06 
release has been for the best...

Regards,

/Pete

