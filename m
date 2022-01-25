Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nCSEk-0007r6-F3
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2022 15:16:18 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36024)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCSEh-0007lU-Or
 for grub-devel@gnu.org; Tue, 25 Jan 2022 15:16:16 -0500
Received: from [2607:f8b0:4864:20::62b] (port=38768
 helo=mail-pl1-x62b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCSEe-0000SD-Sp
 for grub-devel@gnu.org; Tue, 25 Jan 2022 15:16:15 -0500
Received: by mail-pl1-x62b.google.com with SMTP id c3so20433051pls.5
 for <grub-devel@gnu.org>; Tue, 25 Jan 2022 12:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=wYqf0frozE/J95CHHJTbKYsqC7ms4qt3po+Qy/O1eL4=;
 b=Coxc+HtxiZ0f1ry9vFc4Tg3pyDeg8tGhRBPmX2xw2Yx0tkU8hENj6xO+Opm5/OIHJL
 CtGxWsC3Lbbpe1nsDA/+loCNAVdeIsXBQHCTIYf0AjLfrYUodaq/UQ7ZCmJ+ZVNKxZMj
 ADT7I9megHbfIcDy7Zd6fVgwZ6PxpuxJyiOKhmNCbZEt8L2FHmtIsgFsneTvPLg/Jmc5
 sq/pdUQVyi8VMkn4/VuW9j3OzfN/4QEpjuUop53O6CFRhYr3ngd9JmGNJt0fWG6BS60r
 8d2ubByFXo4bcm0Y67Pd5ouaLK4RlX4lShw26+JLbpS2li2vsU8iuGBifDUEqmr8ZMVm
 2Xiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=wYqf0frozE/J95CHHJTbKYsqC7ms4qt3po+Qy/O1eL4=;
 b=ZeITG4o9zCiHO+uOC8EAv+hPzU9vvoD/DrjW8rtjWx0+KsYcgAdHu9O9lnp2/GyOq9
 ePADho94kJdxfHY4FdigQNzK5mjdrxGuCkdB+u5Cuq3VUMhCr9l3NNLVRnUFOqizXtDQ
 6Pbhdl9hhC+Tt8Ar56rMyQUj+KB7HK+R6Jx4kUwHIXaWFXnftNtlrRQkIBGyhEDAdcET
 W2aX4af6LzPNifByGrPHn5f0YolfSiL0J1WtajMWCYyG8iqkfzfDtYepXKjV5I97qYCt
 dEcRAFR9oVd7iieYLFHPwTNdWoiVhAXghp+/+TKDn/NgcR+wu1By8lsY56ikIkI97L6+
 SvTA==
X-Gm-Message-State: AOAM530dJsz77ZBp2LIBRkWicAWLMlkVw/eDlA14AOYDvyst4xs08tjg
 H15LfD84sYj61eHoXyuewQUcKA==
X-Google-Smtp-Source: ABdhPJyBiONeDlC5mE9T1C8b17CRIKfbhjuwwVnXye+lrcKLRMsW+fIwQLTa4g1Dshd7WIfRXeymhw==
X-Received: by 2002:a17:902:8693:b0:148:a2e8:278d with SMTP id
 g19-20020a170902869300b00148a2e8278dmr19496980plo.148.1643141758868; 
 Tue, 25 Jan 2022 12:15:58 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id f16sm19650399pfd.118.2022.01.25.12.15.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 25 Jan 2022 12:15:58 -0800 (PST)
Date: Tue, 25 Jan 2022 14:13:40 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 0/2] mkconfig: use distro sorts when available
Message-ID: <20220125141340.34292877@crass-HP-ZBook-15-G2>
In-Reply-To: <20220121210155.23956-1-rharwood@redhat.com>
References: <20220121210155.23956-1-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::62b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 25 Jan 2022 20:16:16 -0000

On Fri, 21 Jan 2022 16:01:53 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Fixed missing space in Debian invocation and restored redundant elif clause
> for clarity.
> 
> Be well,
> --Robbie
> 
> Robbie Harwood (2):
>   Correct sorting of kernel names containing '_'
>   mkconfig: use distro sorts when available
> 
>  util/grub-mkconfig_lib.in | 94 ++++++++++++++++++++++-----------------
>  1 file changed, 53 insertions(+), 41 deletions(-)
> 

Thanks Robbie,

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

