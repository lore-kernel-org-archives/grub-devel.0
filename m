Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jE9ik-0001tG-Hi
	for mharc-grub-devel@gnu.org; Tue, 17 Mar 2020 06:45:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60945)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <leif@nuviainc.com>) id 1jE9ih-0001mq-27
 for grub-devel@gnu.org; Tue, 17 Mar 2020 06:45:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <leif@nuviainc.com>) id 1jE9if-00058w-Sk
 for grub-devel@gnu.org; Tue, 17 Mar 2020 06:45:10 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:43000)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <leif@nuviainc.com>) id 1jE9if-000509-D5
 for grub-devel@gnu.org; Tue, 17 Mar 2020 06:45:09 -0400
Received: by mail-wr1-x442.google.com with SMTP id v11so24991624wrm.9
 for <grub-devel@gnu.org>; Tue, 17 Mar 2020 03:45:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nuviainc-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=znyISUIfGV0vveS+gmA7Dz4xpDZV3Lvx/eTekjneauU=;
 b=Xh5hr/PerLOiI6lImL91RBXk91UbFiTlm6K39HID/bp7FIAi6dYI8kOKoR4FsJcWeV
 L2oU0ukTRCfBdgMiGsnozmCv7nC6BRE4rAFL9mK5u26Q5ZKVvBxAb4xAeP7si4Hk/tl4
 7GxOAtuRh8o9zs6sqtyJveWBXe3sU+7qUkWOROBJC9bgUyTw2S8O/srNB/hwBD4TGw2L
 HLrkfYW3cHvi3SGR4/83wVsT8nMN4CHxipl1Z/Atmf82SxyQK/krQGFp4KkwrgJlcsRX
 brE3w+WJEJnCtS44Ji7arxt8D18mxkJ+L/q6dwN192lnQXbkxQhvyh+essUU4lvXKp2+
 WEnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=znyISUIfGV0vveS+gmA7Dz4xpDZV3Lvx/eTekjneauU=;
 b=RmEsQR3O6sQT3S4Rxe2UA5tLKi7nJ2CYKfDJrUXNcuOxiEbkrJWpMygXZdwhYFg+Xm
 RHEy2PRr4E93TAFCpjYDpPKQvwBuuJE8mmrweDLNFtM4pIeVsSD6y35IG8Dj/86zGdTO
 yTWy6pBVYx+IV34bbEM3ADPJ07fcI+Qojo/SQ0/NlqtOWXN3CT8/BHj0MtjwX8ZxCmgl
 5gkmOIn23mGLZZXAf9Dgj4Azf316mB6ipsBRoS8EXnRnn5ZuL5NNk932CYjeKVW2BiF+
 h8y+mRM2YeVhZNIpuu8uEFOmVr5cjQCPO8bZRQArH14IYdlbO4pxOcrYCXgxhzb3/iFf
 rO6g==
X-Gm-Message-State: ANhLgQ2Hg0sD+HecW8F1E0xdxgLGRoYpXKJi+92oJ+MRUiHorgzXZhXm
 42dH6SWu1IpBGN/JYlDtIo8qEg==
X-Google-Smtp-Source: ADFU+vun7FJqjo7Rf3ySHwQPWFrK2WsxfGUsZ7T6Ta1iV7IO6hNa5ilIfcXo07Cf88Vgo3ceDRNafw==
X-Received: by 2002:adf:fc82:: with SMTP id g2mr5649459wrr.117.1584441906910; 
 Tue, 17 Mar 2020 03:45:06 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
 [2a00:1098:0:86:1000:23:0:2])
 by smtp.gmail.com with ESMTPSA id r28sm4185844wra.16.2020.03.17.03.45.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Mar 2020 03:45:06 -0700 (PDT)
Date: Tue, 17 Mar 2020 10:45:04 +0000
From: Leif Lindholm <leif@nuviainc.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, agraf@csgraf.de,
 pjones@redhat.com, mjg59@google.com, phcoder@gmail.com,
 Milan Broz <gmazyland@gmail.com>
Subject: Re: [PATCH v3 3/5] argon2: Import Argon2 from cryptsetup
Message-ID: <20200317104504.GR23627@bivouac.eciton.net>
References: <cover.1583866610.git.ps@pks.im>
 <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <20200313131349.txdyacrwo4bexe4o@tomti.i.net-space.pl>
 <20200316172106.qyfnfknrm4uiegtv@tomti.i.net-space.pl>
 <20200316175230.GA4568@ncase>
 <20200316200324.cdufx72f6icnurtu@tomti.i.net-space.pl>
 <20200317055154.GA4784@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200317055154.GA4784@ncase>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Tue, 17 Mar 2020 10:45:12 -0000

On Tue, Mar 17, 2020 at 06:51:54 +0100, Patrick Steinhardt wrote:
> > > some open questions, and I'm not sure I feel comfortable with hitting
> > > master so close to the pending release. Let me know if you feel
> > > otherwise.
> > 
> > I have the same feeling. So, if it is not very critical for you to have
> > this in 2.06 I would suggest to deffer development until the release.
> > In the mean time I think we will be able to hammer out solutions for
> > your open questions.
> 
> Not at all. I'm happy with LUKS2 support in the first place, and
> initially one may just use a PBKDF2 keyslot. It's trivial enough to
> migrate to Argon2 at a later point anyway. So let's defer it!

Yes, it would be nice if we could resolve the heap size issue in a
permanent way for initial inclusion.

/
    Leif

