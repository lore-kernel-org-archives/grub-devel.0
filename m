Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOR1E-0004Uw-BW
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 16:19:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59966)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOR18-0004QL-Vc
 for grub-devel@gnu.org; Mon, 22 Mar 2021 16:19:16 -0400
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433]:44616)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOR15-00063E-UZ
 for grub-devel@gnu.org; Mon, 22 Mar 2021 16:19:14 -0400
Received: by mail-pf1-x433.google.com with SMTP id b184so11873200pfa.11
 for <grub-devel@gnu.org>; Mon, 22 Mar 2021 13:19:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=X0URhxnBud2Noh1QfUeJ5LQO9/mloT8BQ3Gs378Abuk=;
 b=GB1NgD6jFkPDDKIMhNHv0Ukj1xxlM/MlVm99oPG5wz399I9IORl0+xCuBq+Dj9JXsQ
 i3borG2I/hUlq7aWQKxwXbezAJD3CcZ3dZUmKsDpWUNMovap1WbHACNE1w/nAFcPEmuv
 A9TfSQ82TANbHxCPx8KdPaKlNaDNnL/EgdrRLo0miPUIqrKYfp9aLgKAVtLlwRy8c5qe
 LTfIfxOQVgj4W57SbpCrMX233C0Xzb4o8+qAh4CZG3jS3w/CG30wELH0EM7+gQ2oBNJl
 ZYcPxCuQdoN8oq0FsrRm8KCIYzbL79B6QXjJpx5oA9ZjHBLYzP5dtRAQ8TitBZcykpPW
 otzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=X0URhxnBud2Noh1QfUeJ5LQO9/mloT8BQ3Gs378Abuk=;
 b=YXOLy6bTBDkoXFAok/19Gndzt3ZVJrbJrKzhVPT07FCQhFFqd8yQKcpn5J6QRpKqCk
 9z28ztqDeV4rz8yDXGLW1d0ejW04pmFk8KpKEaDAHZCmHVX1EF4ymWAmtMsRFReJV28x
 ZFKBNyKT2gYsemfEqTTQ7X9iIo9637D87Skb1wncdoksbkthdXfOi2Xrs/Ey159+2Gcy
 V55GkDr+o17mObCXfcRyXBpm26mh35+9a2frqf7b0UqBtf31y9ue+Wxms/AuLWoB3Mi0
 E3N7EP9wSvdrm+7x18PQ9cYn2bTkJTBOyPK6oKkV/QXkI4PYDtYy/yQ9JiLMFImt2zwI
 W0Lw==
X-Gm-Message-State: AOAM530bDPgp0s2i0qaH3MWs4UYeA5uHSZOSqmLtaf/ZvDPWjaI3Lk/J
 Srck86ZvvEInjccrkq6bwZJtAw==
X-Google-Smtp-Source: ABdhPJx9tH8FvepKe5BQh8mHMRMHz1DVqX15P+WIU1ESGfin2XwIh8vRsO6F8DjHMRVC+M3liQIhDQ==
X-Received: by 2002:a63:1402:: with SMTP id u2mr1063796pgl.417.1616444349975; 
 Mon, 22 Mar 2021 13:19:09 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:ab16:db00:db6a:6518:a1d2:8f2d])
 by smtp.gmail.com with ESMTPSA id nk3sm269767pjb.17.2021.03.22.13.19.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 22 Mar 2021 13:19:09 -0700 (PDT)
Date: Mon, 22 Mar 2021 15:19:06 -0500
From: Glenn Washburn <development@efficientek.com>
To: Colin Watson <cjwatson@debian.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, mchang@suse.com, Marco A Benatto
 <mbenatto@redhat.com>, Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
Message-ID: <20210322151906.5946fb23@crass-HP-ZBook-15-G2>
In-Reply-To: <20210322161626.GN26923@riva.ucam.org>
References: <20210318113026.24963-1-mchang@suse.com>
 <20210322152000.ebheegnkkhpqa4d3@tomti.i.net-space.pl>
 <20210322161626.GN26923@riva.ucam.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=development@efficientek.com; helo=mail-pf1-x433.google.com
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
X-List-Received-Date: Mon, 22 Mar 2021 20:19:18 -0000

On Mon, 22 Mar 2021 16:16:26 +0000
Colin Watson <cjwatson@debian.org> wrote:

> On Mon, Mar 22, 2021 at 04:20:00PM +0100, Daniel Kiper wrote:
> > NAK for this patch and others "fixing" small MBR gaps. I am not
> > going to deal with this kind of issues any longer because a few
> > folks in the world cannot/do not want/... reinstall their systems.
> > Sorry guys.
> 
> I'd just like to say that I think this is an unfortunate mistake, and
> puts distributions in an invidious position.

Forgive my ignorance, this seems like a fairly simple patch. While I
personally do not like maintaining patches just solely for myself, my
understanding is that distros are quite accustomed to carrying patches
for very long periods of time (indefinitely?). Is part of the push back
because its onerous for distro/package maintainers? Or is this more a
coming from a matter of principal?

Glenn

