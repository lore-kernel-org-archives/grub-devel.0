Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNhmC-0000ZR-Pv
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 16:05:20 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60900)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nNhm6-0000Wp-4d
 for grub-devel@gnu.org; Fri, 25 Feb 2022 16:05:15 -0500
Received: from [2607:f8b0:4864:20::72e] (port=34741
 helo=mail-qk1-x72e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nNhm1-0005oR-JE
 for grub-devel@gnu.org; Fri, 25 Feb 2022 16:05:12 -0500
Received: by mail-qk1-x72e.google.com with SMTP id 185so5611446qkh.1
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 13:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=MDLgeFGqzNK4U93MAEe+h9H7CVR8sY8gtLDSROpHGSU=;
 b=cJsFXWSTkWIIV1pepHyvXCUGgpq7Ypd0GWdMXMDh1reSg5HmUY0SYx7EbeCDECmIbt
 0cTOhT4KAu9x1DMlDIL8w9jXGEvd4bSsQi5HJ4v90CBOh6RjWBwbDA9cgQI9mJ1AmPuz
 Jm5Vt5XZwelbBhatOtCp9wI0K+k0hwB/rmVOikM9Icvn+jiATNrYPqZjGcyJXCB4RNg6
 DKGtVAG5hVkZsqqf9rRawKDrkbrucDWH0K8y9va9kjO8M7jU6ucluqJnk65+WdqtI2n7
 tMDCIAVxhlM0p25V/JAJ6d4dc4L29DP8OOOwwopLQjxVTzTQSwvCcQrnIzkj46xVJYeF
 gNkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=MDLgeFGqzNK4U93MAEe+h9H7CVR8sY8gtLDSROpHGSU=;
 b=NxkgCQO1KCv6R1o9eqlt3jETThZQ5K1YOEY/5PaFyFSFUNTC18L3UZdDvIdgxOp0nK
 HDemfYa1qD4ns9veIxK7adfhGKRTvi8A5VCyYP/H9JOB6u4OrHBwEFPjUyqF3qtKlgn1
 dGfrDUah43/KEzu2OIv7cyMc6zfauMQwnxTeT9VGdp/aBFpD2nD7xYuuBP3Z2Wr9qeME
 t8HQ7b4WZdZZx6/1xThy/DKLCCo6PxZHAZO9SRykgJiPwUNgM5f3MQqhsSh9nqedDKaR
 s9e9UWY952l7mJPNMKofo8udJU0p2KXLgFmTo3DQJsdnKS1oy+H/b/tODTWBT6ffXyOp
 lUiA==
X-Gm-Message-State: AOAM530XZKfRYOlLd9CfnRXa+Y9mMskZfxLMQm3yvw+mJGOA1hxA0mlH
 /TtDAhQOLKvPYMmg8VtIEaf1XznxxtCoPg==
X-Google-Smtp-Source: ABdhPJwT/YgcSJSWil5hK+Bcef5kF3vIRGg40DZ5krsEMfibKbOAmzTXFqNMBrrwqvV16DRIxjifcw==
X-Received: by 2002:a37:9e49:0:b0:60d:d35f:b7f2 with SMTP id
 h70-20020a379e49000000b0060dd35fb7f2mr6014966qke.230.1645823108293; 
 Fri, 25 Feb 2022 13:05:08 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 m29-20020a05620a215d00b0047ec917d4b9sm1659489qkm.56.2022.02.25.13.05.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Feb 2022 13:05:07 -0800 (PST)
Date: Fri, 25 Feb 2022 15:04:57 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/3] mm: Export grub_mm_dump and grub_mm_dump_free
Message-ID: <20220225150457.5f9ccf87@crass-HP-ZBook-15-G2>
In-Reply-To: <20220222180339.36tg37h42wy6vqx3@tomti.i.net-space.pl>
References: <cover.1644949742.git.development@efficientek.com>
 <9cb149cfeb82b477df0147e4c35560fb3e15253f.1644949742.git.development@efficientek.com>
 <20220222180339.36tg37h42wy6vqx3@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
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
X-List-Received-Date: Fri, 25 Feb 2022 21:05:17 -0000

On Tue, 22 Feb 2022 19:03:39 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Feb 15, 2022 at 12:36:42PM -0600, Glenn Washburn wrote:
> > These functions may be useful within modules as well. Export them so that
> > modules can use them.
> 
> Though there are no users for these functions today. So, I am not
> convinced we should export them.

How do you know there are no users for these functions today? As I see
it, the point of these functions is only for doing memory debugging.
They should not be enabled in general use. So no modules should ever
use them unconditionally. Also, here they are only export _if_
configure was passed --mm-debug or MM_DEBUG is defined, which is never
don't by default and likey only done when someone would be more likely
to use these functions. I'm not quite following what the concern is.

Glenn

