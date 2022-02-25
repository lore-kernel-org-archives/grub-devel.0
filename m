Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNhdm-0008NU-Ce
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 15:56:38 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58810)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nNhdk-0008MO-UI
 for grub-devel@gnu.org; Fri, 25 Feb 2022 15:56:36 -0500
Received: from [2607:f8b0:4864:20::633] (port=38436
 helo=mail-pl1-x633.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nNhdh-0003i4-BA
 for grub-devel@gnu.org; Fri, 25 Feb 2022 15:56:36 -0500
Received: by mail-pl1-x633.google.com with SMTP id h17so223811plc.5
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 12:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=4VMXfHoxJt1J8GH4k3pVbWhyAbxLWLW6laNkTiAxzA8=;
 b=solAqlc3sBknQv+7SV9DDdQBuNysmoNUL3xQozQCfJ6oZCVYYJkrHT3K9H1B+9hLF9
 NcxqTKoRRme/TCOz7CfN2cldRbMdPLwpYSGSN+cZ318w0Zp8dvKo1F5oFWksuhdraDbV
 sqIk+JU+mIUw175MCCHYaGfEi9q1vaGAo1BN/fhXsunkJghjWH3i/cj4AmYiVZH+EcWd
 Gu5LdnzxZwB8zZ4GFviqHf8Xa0FGj5cY4Gt3HKRLWouXiduyQkmtWAo8ovJ/U3QyAFvY
 tncSnm72xzjcOIhmmL5yxphlNesjAA/WwOJPfMnUFci02L6JVgn+yrakemJpcFKpsLKo
 UbCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=4VMXfHoxJt1J8GH4k3pVbWhyAbxLWLW6laNkTiAxzA8=;
 b=IeXIe1uybxJXBOUWm92W1HhuNSgjIwJyPyZ8MSbW+F7dBHll1dGQuV/VWLNY8FmCwC
 OCvQFpZwZX41M5BKp6ZxCB/ifw4UbPAGJHDlIWAgjP+xUOluY3esEb9YysZWCbFSZhza
 OSwQ+/qopaEj3bnxjoss+I9RRQeynSvQIBRxASeRrigNiz0PhEcTiGpsQRJHG4Q/PkR1
 a8QbjOvjqOutXJfNUOU+6iGo2aYlG2XyI2o9CLN6INfVgJii9bueLb/QQKdCu61TulMH
 EyfCokaQuA17rsvR7Km29WDCUhbi/1tYVypNtnY3LNyq0CDGkPBK4SmeIz3JEoSF6POi
 Tw4g==
X-Gm-Message-State: AOAM532mZh2Ydl5o/OVHLMr/7IhN+95vQGDfuO1iAOpjC0pHLl87TRrW
 Hl/VgYly29u3iEgr7Eq0TVuXkzomPl4DcQ==
X-Google-Smtp-Source: ABdhPJw0/ZTY541wNhs32gVz89MiFpJEpJ2rtC7u0epNFR7jJ3/dpwe4NUdYMiZEMQeJbvB/zF2+rQ==
X-Received: by 2002:a17:90b:3587:b0:1bc:87f6:73ae with SMTP id
 mm7-20020a17090b358700b001bc87f673aemr4922768pjb.14.1645822590252; 
 Fri, 25 Feb 2022 12:56:30 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 131-20020a621989000000b004df51429f31sm4456214pfz.79.2022.02.25.12.56.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Feb 2022 12:56:29 -0800 (PST)
Date: Fri, 25 Feb 2022 14:56:11 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] misc: Fix whitespace formatting
Message-ID: <20220225145611.7cf28e43@crass-HP-ZBook-15-G2>
In-Reply-To: <20220222134939.4cwcl76rryiqaepe@tomti.i.net-space.pl>
References: <20220215184444.2439849-1-development@efficientek.com>
 <20220222134939.4cwcl76rryiqaepe@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::633
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=development@efficientek.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 25 Feb 2022 20:56:37 -0000

On Tue, 22 Feb 2022 14:49:39 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Feb 15, 2022 at 12:44:44PM -0600, Glenn Washburn wrote:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> > Daniel,
> >
> > I think I recall you saying you accumulate whitespace fixes. So here's a
> 
> Yeah... Sadly it looks it will not apply to the latest upstream... :-(

Hmm, I just did a fetch of master and at commit a9c22577. That's not
the latest? The patch does apply albeit with the hunks being offset.

> > patch to add to those, if so. Otherwise, the commit message could probably
> > be a little better,so feel free to modify as desired.
> 
> For patches like that one I think it is enough to have proper subject.

If you want to fix the title, please do. I can fix the title if this
needs another version to fix it for current master, but it seems fine
to me.

Glenn

