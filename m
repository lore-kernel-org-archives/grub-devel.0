Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSXZS-0001RH-Sh
	for mharc-grub-devel@gnu.org; Thu, 16 Feb 2023 01:16:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSXZP-0001Pr-F2
 for grub-devel@gnu.org; Thu, 16 Feb 2023 01:16:39 -0500
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSXZN-0001qL-0S
 for grub-devel@gnu.org; Thu, 16 Feb 2023 01:16:38 -0500
Received: by mail-qt1-x82d.google.com with SMTP id h24so1226707qtr.0
 for <grub-devel@gnu.org>; Wed, 15 Feb 2023 22:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=7M7K7LsDATANDzJKWm06HD7/N0XlI93fPkqaK+knquE=;
 b=X37vKqutb6VRxYgHrrT0f83BPLJJPX6D9aot4klZ/YN3VgFyvPz6B+AgmVMCMLJZaY
 6ygSBGeZPS+1xbalYxHGXxrcs3an4o0iThtzCVDmaWGkLLd8AxOTLGdTkPcCS0/ak8dG
 aLmh7ueP4iVtFUbhoaXUc+Pt2znXr+aXPlIHeuLNem1Su/Tumu1OWyPcpRE3so3MDHUt
 ajVlDuYLiORCtHcIOE3maT+XpXp1Ao3ZxVBJepS48NKty4U2ltIDBexa1BzuzqxRxgaZ
 XlWHo39zm1GOO4+5xpoz6fv1Zui1lFQaK0raAPe5Q8HX4xQlCuZazh9dNXB29sppQL1z
 eYkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7M7K7LsDATANDzJKWm06HD7/N0XlI93fPkqaK+knquE=;
 b=hs+kgLvE4lpMZAUDPhLsqreYL2RKSQX4aeDv0QgQ0+8d1lr51UZ5id3jfuEbw1ie2p
 wNlRgjjTDMsDe2FgKkhXOGI5yVzIW9G1n8hok98TrHFoJYhALJa7hxcylgw36ctVAzPh
 UpNK55g+mUqcsHa4Xzc1StVuk10ewW1IIqsTRh25m6b4SuzbEIKz7O6Peh8sTQXC+O02
 3MuRZSMQCxlInS3hpI6D2iATw/ALb4OcPT3URTL8VKf6mE/9ykSJKR7ondXRU21/yAhn
 GgU5QJ0W0Xd43wfjgJxWBBgBVb9XMNAQ/x/M7U1ZhvvuASiZs5GWCJ4vhRztcr6x2I2a
 xlpw==
X-Gm-Message-State: AO0yUKVXSQYSh+YVHQhtU9nltocrK+dqcS7GSCDndVvW20mT4cmgwWTv
 FRD7pnZl71JxlcEWfMRtXOvEAA==
X-Google-Smtp-Source: AK7set+ZcAHt+Up4/uHJxtyc6hPRR1Tcb6xemcSBZtEkYaCFBalKTQV55pccnooyJAo4IPNQO/WUvQ==
X-Received: by 2002:ac8:5acb:0:b0:3ae:2272:e43c with SMTP id
 d11-20020ac85acb000000b003ae2272e43cmr8722835qtd.29.1676528195504; 
 Wed, 15 Feb 2023 22:16:35 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 f17-20020ac80691000000b003b9b48cdbe8sm674490qth.58.2023.02.15.22.16.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Feb 2023 22:16:35 -0800 (PST)
Date: Thu, 16 Feb 2023 00:16:28 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: make check: grub-mkrescue fails missing unicode.pf2. Leftovers
 in /tmp
Message-ID: <20230216001628.1d5008bd@crass-HP-ZBook-15-G2>
In-Reply-To: <20883390706746626444@scdbackup.webframe.org>
References: <20230214110050.7c9a0f93@crass-HP-ZBook-15-G2>
 <20883390706746626444@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82d.google.com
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
X-List-Received-Date: Thu, 16 Feb 2023 06:16:40 -0000

On Wed, 15 Feb 2023 09:51:18 +0100
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> Glenn Washburn wrote:
> > IIRC, xfonts-unifont is pulled in by the unifont package on Debian,
> > but it is the one with the files you need. No, its not documented,
> > but then not every single debian package name needed is documented
> > because the documentation is partially distribution agnostic. If it
> > were documented it would be in ./INSTALL, which does talk about
> > needing unifonts. If you'd like to modify that file to help other
> > Debian users, I'm supportive.
> 
> Unicode is mentioned two times in INSTALL.
> Once for building "GRUB's graphical terminal (gfxterm)", once as
> "Platform-agnostic tools and data".
> 
> There is also a section "Debian named packages required mostly for the
> full suite of filesystem testing" which could host the name of the
> needed package. Although it is not about filesystems the mentioning
> could be justified by the word "mostly" in the headline.
> Or it could be mentioned as own point one level higher under
> "Prerequisites for make-check".

Yes, this makes sense.

> But actually the lack of unifont did not hamper building GRUB from
> git. So i would expect that this tolerance is somewhat reflected by
> the tests.
> 
> How about putting in tests/grub_func_test.in a test for the existence
> of /boot/grub/fonts/unicode.pf2 with an informative error message if
> it is missing ?
> Since we know that xorriso under grub-mkrescue will cause early
> failure if the file is missing, there is no use in running grub-shell
> with the demand for unicode.pf2.

Yes, I like this. And in your case you got a test failure, when you
should get a test error, which indicates that the test could not
actually be run and so was not a true failure.

> I see that grub_func_test.in already has provisions to declare
> "Functional test failure". Maybe the new code path could join that.
> Or it could be declared as skipped. (I still have to find out how to
> cause a SKIP message in the test log.)

A SKIP is caused by exiting with code 77. However, that's not what
should be done in this case.

I'll send a patch for this soon based on these suggestions.

Glenn

