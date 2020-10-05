Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kPJjQ-0000Mm-HA
	for mharc-grub-devel@gnu.org; Mon, 05 Oct 2020 02:12:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39580)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kPJjO-0000Jn-5s
 for grub-devel@gnu.org; Mon, 05 Oct 2020 02:12:18 -0400
Received: from mail-qv1-xf41.google.com ([2607:f8b0:4864:20::f41]:36574)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kPJjM-0008T0-0i
 for grub-devel@gnu.org; Mon, 05 Oct 2020 02:12:17 -0400
Received: by mail-qv1-xf41.google.com with SMTP id ev17so1133989qvb.3
 for <grub-devel@gnu.org>; Sun, 04 Oct 2020 23:12:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=0DzipY1PWs2zmV4cbs7VSWo2HWwC/qQJoepmi7NeWrw=;
 b=fnBwUqnLdBURTK17fGLm1woaBjQvwQJyRoA2eRfT848ftKvAPZa3pr8uG+WBkW8DmE
 TD4tZdp4CHeB7DLMJrufecVrlHr5qgJNODm0/HM5qC97nBPpLj8T3VjpdyqK7aHd7XMN
 cuH16IbBa3Bd6j/Gd1vtNqL4/GpiQgHj1os7G65ri+Y0zbPhGUiP5D6UxFEmMArxo0Gd
 lTtgenS6W98Bk+kANE6slZ0D6H5x7arnmVitH3cPYY96UJlgo9hVl00IpMOz4kRMC+0R
 6qu00xk5QmhkzqCrICuB7HfOgzZcbIjffYmWAwObtfXJLo+wyk55o9PjnwMSXQDecX1f
 qcPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=0DzipY1PWs2zmV4cbs7VSWo2HWwC/qQJoepmi7NeWrw=;
 b=VDZdN3yhTsqahPMbx2KiEUmIFKWQ2hDOP660erRZ0xG0FaBtnaWcciqf1qgjQhwSEN
 vszQ/zi50qxKbUSrBR6fdPDYl54JrmnfcGMix+mBw0FnO64SfA1vUhOPv830SaxDtC4t
 b37OEZs4moU/B1cSg2o7Xp8FDYRc3g/jbzHNWFI3jp7iMos2RbcO71FwGF7VA48c3VLV
 E/0Ado497s0JFeSdO/ypg8JGZOADdXmoaAt82v4aoCRofs7hTwB6ejPLrDgST1X2hK/W
 M8sruf4L+rsJzsRqFCmdzETbHaf4ARzK9h4uB/hlnLcsA0R8AUVPX5ul2bLK0vhf7BfG
 M/5Q==
X-Gm-Message-State: AOAM533D+K7tS20uTHv4/xGkbnQ47lvTwpa4EOJC+RPHV59cg+Qag/M/
 dDGC/Km997bA0cIOaBnBmy7i5w==
X-Google-Smtp-Source: ABdhPJx3653YjNRIO98cebt6KK9GZvLDvb1hM1q/LDnfcVwFKoe4Pa+ldAyIF34nWOxaBopwQMTVWA==
X-Received: by 2002:ad4:57a7:: with SMTP id g7mr13180948qvx.10.1601878334662; 
 Sun, 04 Oct 2020 23:12:14 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id f13sm6385859qko.122.2020.10.04.23.12.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Oct 2020 23:12:14 -0700 (PDT)
Date: Mon, 5 Oct 2020 01:12:11 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: development@efficientek.com, grub-devel@gnu.org
Subject: Re: [PATCH] error: Do compile-time format string checking on
 grub_error.
Message-ID: <20201005011211.03955289@crass-HP-ZBook-15-G2>
In-Reply-To: <20201003173429.33e3eeea@crass-HP-ZBook-15-G2>
References: <20200731143323.1650165-1-development@efficientek.com>
 <20200917142923.4hvvnfmzxfwl65rc@tomti.i.net-space.pl>
 <20201003173429.33e3eeea@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f41;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf41.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 05 Oct 2020 06:12:18 -0000

On Sat, 3 Oct 2020 17:34:29 -0500
Glenn Washburn <development@efficientek.com> wrote:

> On Thu, 17 Sep 2020 16:29:23 +0200
> Daniel Kiper <dkiper@net-space.pl> wrote:
> 
> > On Fri, Jul 31, 2020 at 09:33:18AM -0500, Glenn Washburn wrote:
> > > Fix the many issues this uncovered mostly related to incorrect
> > > length modifiers.
> > 
> > Did you test the 32-bit and 64-bit builds with this patch?
> > 
> > Daniel
> 
> I have tested that this patch does indeed compile on i386-pc and
> x86_64-efi. Is that what you're wondering?  Is the patch not compiling
> for you?
> 
> You can verify that these are all issues by solely applying the patch
> to include/grub/err.h and building under a variety of target arches
> and platforms.

I notice now that both 32-bit and 64-bit builds will fail with this
patch applied to master.  This patch assumes some code changes in my
patch titled "luks2: Fix use of incorrect index and some grub_error()
messages." that has been sent to this list and changes from another
patch I forgot to include.  I'll resend the patch with the changes from
the missing patch, but still require changes from the previously
mentioned patch sent to the list.

Glenn

