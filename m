Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1knr29-0000Xf-N3
	for mharc-grub-devel@gnu.org; Fri, 11 Dec 2020 17:37:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39356)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1knr23-0000Vk-1N
 for grub-devel@gnu.org; Fri, 11 Dec 2020 17:36:59 -0500
Received: from mail-ot1-x344.google.com ([2607:f8b0:4864:20::344]:36691)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1knr1y-0007bN-5n
 for grub-devel@gnu.org; Fri, 11 Dec 2020 17:36:58 -0500
Received: by mail-ot1-x344.google.com with SMTP id y24so9734022otk.3
 for <grub-devel@gnu.org>; Fri, 11 Dec 2020 14:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=L4aBJmuQo7qDrobkUORBOpcU6ucukRBz4LIlT82Fjok=;
 b=EllXIIpoqegco8yNhmsgkquofJOl3wu1CWSWnYlNY4rssy5EKsA3w0BQFyynekt6pW
 a+m9UGTSxWRZoTgeg2M6tr0RaF+679YNXD+uuLZASC/PHfGtQGhveK78/D7uOl/Pgh1D
 hOqGJCaoiwFaGUB/bic1hztUpFuq448Xmvu+u007vvic7wgW4R6XVktE7dpjm4htAq0M
 D0h1llaN2l5DONtj80V52IQy+9nBKNx0IG1M6uVcinqecs0E14rwgYs/aFnbwWTGr37i
 Va3aNYITkH3/+6200+6Swc1CjiyKBGZAIqGpjmTvqC6WaBErSb+fFfmTbVeg0WkTANRe
 q5cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=L4aBJmuQo7qDrobkUORBOpcU6ucukRBz4LIlT82Fjok=;
 b=QpqMiOueO5LxJdi2ipGtm5vIUjYqQO+OPeR011YbTLhiLfPPCzOd6LJjv6uuR6mQju
 /XMO27e5t728HnX7wjsiNwwzRfg0y4pOo42zC6j184HI0nLETaD2sFHCFQSylVCpWSDQ
 mfr2lPGjJRbpVJT7XOM3tNYFMeVnymOENTVpHdrJ2bF6ANsF3Qcet0ZrzHWeX50rMgMR
 bs+8rCv4yk8bBDRN9xI/M5HwhSZG1d39X71Ho6Glgt9SRxijuvI1xM/3mGkITQFQ5/BA
 Pb8e2nrZgBOFSVeRVodIekwKWX9vK12dpxNZuOrpmJCSr22pe6QdooL2H8XxtNOtwA/S
 sFDQ==
X-Gm-Message-State: AOAM533+cYTf+RXhTn9kQ993UvCKtcAsZDDqT+rXCiNnF+aSIVQ7ll1A
 7QcXh5Otuh3XUV/2hrJoKz6ojtEZUKElog==
X-Google-Smtp-Source: ABdhPJxqXAj1bIL++BgEkqKWxZanSTngFDhP/4u2jibS6FfuzJ7KVgNrEwFpQS/QQuaj6CnWah+wOA==
X-Received: by 2002:a9d:3664:: with SMTP id w91mr11513240otb.227.1607726212356; 
 Fri, 11 Dec 2020 14:36:52 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id n31sm2145320otn.33.2020.12.11.14.36.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2020 14:36:52 -0800 (PST)
Date: Fri, 11 Dec 2020 16:36:38 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] loopback: Do not automaticaly replace existing
 loopback dev, error instead
Message-ID: <20201211163638.5b0fe767@crass-HP-ZBook-15-G2>
In-Reply-To: <20201210165520.ozebttpphamwfueu@tomti.i.net-space.pl>
References: <20201127083624.3482953-1-development@efficientek.com>
 <20201204015711.4102520-1-development@efficientek.com>
 <20201204123444.2oclma3xxycg4tue@tomti.i.net-space.pl>
 <20201207225216.5debc3a6@crass-HP-ZBook-15-G2>
 <20201210165520.ozebttpphamwfueu@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::344;
 envelope-from=development@efficientek.com; helo=mail-ot1-x344.google.com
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
X-List-Received-Date: Fri, 11 Dec 2020 22:36:59 -0000

On Thu, 10 Dec 2020 17:55:20 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Dec 07, 2020 at 10:52:16PM -0600, Glenn Washburn wrote:
> > On Fri, 4 Dec 2020 13:34:44 +0100
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > > On Thu, Dec 03, 2020 at 07:57:11PM -0600, Glenn Washburn wrote:
> > > > If there is a loopback device with the same name as the one to
> > > > be created, instead of closing the old one and replacing it
> > > > with the new one, return an error instead. If the loopback
> > > > device was created, its probably being used by something and
> > > > just replacing it may cause grub to crash unexpectedly. This
> > > > fixes obvious problems like `loopback d (d)/somefile'. Its not
> > > > too onerous to force the user to delete the loopback first with
> > > > the `-d' switch.
> > > >
> > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > >
> > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> > >
> > > Daniel
> > >
> > > PS May I ask you to create new thread for new version of the
> > > patches instead of attaching them to previous threads?
> >
> > These two patches were not meant to be a thread together, ie
> > separate patches, which was why I was treating them separately.  I
> > can see how that might be confusing now.
> 
> I was also referring to the LUKS2 patches, sorry if I was not precise,
> which are always connected to the first thread created. This is
> confusing too. Could you create separate thread for each version of
> patchset in the future?

I was keeping them together because that was its easy to find the
comments from the previous version of the patch series to make sure
things weren't forgotten. Honestly, with more experience with
submitting patches this way, what I like best is to always send a new
version of a patch series in reply to the very first cover letter, so
each new version of a series is at the same thread depth. In my viewer,
I can collapse the thread to the patch series version when I don't need
to see anything in that version and the versions are ordered in
alphabetical order. I only started doing this with the LUKS patches
after v4, so its still confusing because there's a thread depth of 6 or
so before each version is at the same thread depth. Perhaps, its not a
big deal to have versions of patch series connected with previous
versions. I'll create a new thread for the next LUKS patch series. On
further series, I may consistently use the above method (unlike the
current LUKS thread) and you can tell me if you still don't like it.

Glenn

