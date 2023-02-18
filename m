Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pTVmP-0000eu-VH
	for mharc-grub-devel@gnu.org; Sat, 18 Feb 2023 17:34:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pTVmN-0000ec-Sv
 for grub-devel@gnu.org; Sat, 18 Feb 2023 17:34:04 -0500
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pTVmL-0004Gj-Ee
 for grub-devel@gnu.org; Sat, 18 Feb 2023 17:34:03 -0500
Received: by mail-qt1-x82e.google.com with SMTP id o8so1129337qtr.6
 for <grub-devel@gnu.org>; Sat, 18 Feb 2023 14:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=l0eC4C4NNAGM0yT6XY8WKlWe1Ur5DP9m+qh32YlA33k=;
 b=lmNMrRqHEJ3cglsdY4st2vYw+MVBNoEDRx41QeBW5L2ZLeYH/5HBs1zzoCdCRM2p1b
 Bzy7nSToN2/bAyGBWIewzzTrnVQ5KncEkUyBEsb6GQWPpz/5+XjKagteV/oGrywPOCT4
 +XZk9b6Z/U7FmUkZRru2FtJhOdWuZ8nKrUlYPUfaIFv7ALhwi0EGSpo1gwYaJbnQ6ayS
 1xZG/hMyl2PLVtyO+nbz7mJ+UjhFTzBGJ6DV6T1Opqj8CnOivK6WeUr/ZDcVKp4rNchR
 crBM1Ie9GZKfa1CVah3bUkyWLSiC5fju9VUVOjTdePeNPnMNCnq21YFXQx2UUOVNWh1i
 yh7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=l0eC4C4NNAGM0yT6XY8WKlWe1Ur5DP9m+qh32YlA33k=;
 b=MVD03ECRLUlU56j1uVvDZoa/efMV/XxR3jZ2jZy11JVHzkbWBGBRaQWnPSOJdBf2jl
 jm4/Z9d7YehF+tI/pYNmKrARAAjLnKMTWXs+9fzipGco4LOaRerIfjOUMIXPJ/PjIO8i
 gD9KKSkXME7XbqQKOzSWNHF6ctZ93+IgctezZfYqlXykOFfYzcO4LggWV7eQqANlwAuQ
 IWUrM0q4DLy4r9GSdGS9ksLVxDk0CF9D0hZr/hy/dZQh95btIqqQEoBYdXFWGb3z36V3
 aoWD46C/OvVt1BeKbHbB6KXHKVFqueWJGsI0LbBthkTtPwAVsxfD08w9cv52rhKuyqRW
 GGAg==
X-Gm-Message-State: AO0yUKUayAxMjf6NpUd4XAShbnbAFmiWRT1j8WYK+oORVdBXBSsrGPGz
 camIJMMUB/gAbHnGFAqCRyNKng==
X-Google-Smtp-Source: AK7set+6VY7XFAonDwGHZlWaCzWkVRMqWafjADlQeg3XCJOdJosIR8NLdUqe70uIJUeHjaKYvWf1JA==
X-Received: by 2002:ac8:7d4e:0:b0:3bd:e77:fabe with SMTP id
 h14-20020ac87d4e000000b003bd0e77fabemr15492917qtb.26.1676759639603; 
 Sat, 18 Feb 2023 14:33:59 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 e4-20020ac84e44000000b003b9bca1e093sm6188235qtw.27.2023.02.18.14.33.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 18 Feb 2023 14:33:59 -0800 (PST)
Date: Sat, 18 Feb 2023 16:33:52 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH v3] tests: Add pathological iso9660 filesystem tests
Message-ID: <20230218163352.3c40a797@crass-HP-ZBook-15-G2>
In-Reply-To: <46553908148521047429@scdbackup.webframe.org>
References: <20230216115920.224b16cc@crass-HP-ZBook-15-G2>
 <46553908148521047429@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 18 Feb 2023 22:34:04 -0000

On Thu, 16 Feb 2023 19:36:40 +0100
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> Glenn Washburn wrote:
> > > > +echo "Testing for proper recognition of CE loops ... "
> > Ugh, this should be "echo -n".
> 
> My make "check" wrote:
> > >   Testing for proper recognition of CE loops ...
> > >   FAIL (iso9660_ce_loop)
> > >   FAIL iso9660_test (exit status: 1)
> 
> Actually this looks quite ok to me.
> 
> With
>   echo -n "Testing for proper recognition of CE loops ... "
> and a disabled loop breaker i get in test-suite.log:
> 
>   Testing for proper recognition of CE loops ... FAIL
> (iso9660_ce_loop) FAIL iso9660_test (exit status: 1)
> 
> which looks to me like a newline is missing.
> 
> 
> The combination of "echo -n" and "..." seems not to occur in the GRUB
> code: $ grep -r 'echo -n .*\.\.\.' . | less
> 
> Some echo without -n have "...":
>   $ grep -r 'echo .*\.\.\.' . | wc -l
>   65
>   $ grep -r 'echo .*\.\.\.' tests
>   tests/partmap_test.in:echo "Checking MSDOS partition types..."
>   tests/partmap_test.in:echo "Checking GPT partition types..."
>   tests/partmap_test.in:echo "Checking SUN partition types..."
>   tests/partmap_test.in:echo "Checking APPLE partition types..."
>   tests/partmap_test.in:echo "Checking DVH partition types..."
>   tests/partmap_test.in:echo "Checking AMIGA partition types..."
>   tests/partmap_test.in:echo "Checking DragonFly BSD disklabel64..."
>   $
> 
> If "..." as line end is too near to ./configure style, then how about
> 
>   echo "Testing for proper recognition of CE loops:"

I think the without the new line looks better to me, but it is more
consistent with partmap_test as it is now (and less consistent with
grub_cmd_cryptomount). Either way it does what it needs to do and is
easy enough for a person who needs to look into it to understand. So
I'll leave it as is and see if Daniel has any suggestions. Thanks for
surveying the code to see what makes sense in terms of consistency.

Glenn

