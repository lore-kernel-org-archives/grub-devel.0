Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1FJy-0000Om-PU
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2020 16:38:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44996)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1FJw-0000OT-L5
 for grub-devel@gnu.org; Thu, 30 Jul 2020 16:38:32 -0400
Received: from mail-oi1-x243.google.com ([2607:f8b0:4864:20::243]:44046)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1FJu-0005gw-F5
 for grub-devel@gnu.org; Thu, 30 Jul 2020 16:38:32 -0400
Received: by mail-oi1-x243.google.com with SMTP id h3so1289516oie.11
 for <grub-devel@gnu.org>; Thu, 30 Jul 2020 13:38:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=C8IKXqH1keQNKWbW3QI49Fdq5ejKos43Tm9DlBsxbEA=;
 b=YHeKoTX0kBT5ja2c54xG6NK2psWHbdNhXvyt0qV0lHvmv1roUvM/X1d87zMhWnt7yE
 Kr2xd+eQ4tPoL+tImoKadG4JOXzUf9ifz72KieXVubCpzUhaWBSs2gVeMPBdqQ3/heA2
 z7CqelvzTX5wVd+dCCIxWO15zANWP5qKPZkgLjFGZwcRGYJYmFO0/uqap/mGEe0OWIKa
 jjHGt0W4A1ex2TFltW/eVas9ErA9x/TC4/mZ10mJ5fjdWrVYDbGXs9es/mYp9hSKoiiq
 TNM1DrQuusAESVren0+2onIREJvDIcKEP9A5E0A1nFJSqm3M0H4XbgRjb5IXFAg1bCod
 k5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=C8IKXqH1keQNKWbW3QI49Fdq5ejKos43Tm9DlBsxbEA=;
 b=UHkqKjMgGtyqdRxtU9p0DluCmLY9yIjN+VNbcavE7m+quVZqQ5OTtwzHKpuN2q/WET
 bmSDZN6904Bezr7XOzdOqlnrT/s477tGwHtOUnWHFc+LFmmiedhAMd9C6f/sLXkHzura
 m3E9nM9E6nViU7jLNptDlMISfj1tJVWcUktRFecN9q+D/wrFU/w/W2YFCnrAo4FuJcuI
 w827Wbqes0Cd17IW8mEZzbwPHoHuoksO7Wkrwbuoca7JZApZbjA4eP2AcYKrr1eqxAPR
 FJeiNpRmyA5ofWp1MjkrbCFD33OY74rKS/SERt1me/GqiDlqO9C9COZdSSrCA21KnS2l
 8YCg==
X-Gm-Message-State: AOAM530UaEqQtK+ljpQFfzc8rJgl/E/Li9Jc/piZ9MrZv5fCVHzlfuVQ
 K+P9fumrmw6Td3X0VrQhRyhFoQ==
X-Google-Smtp-Source: ABdhPJyoFD+En0XScfkkqfS7Zef9SaXKM2EzYwkCrASXDepgroq6dnsXSnKb22FACRbkOLboHZLb+Q==
X-Received: by 2002:a05:6808:199:: with SMTP id
 w25mr592054oic.38.1596141509006; 
 Thu, 30 Jul 2020 13:38:29 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id p9sm871107oos.39.2020.07.30.13.38.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 Jul 2020 13:38:28 -0700 (PDT)
Date: Thu, 30 Jul 2020 15:38:20 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 05/17] luks: Add support for LUKS2 in (proc)/luks_script
Message-ID: <20200730153820.1aa3c72d@crass-HP-ZBook-15-G2>
In-Reply-To: <20200730151454.GA39309@tanuki.pks.im>
References: <cover.1596056714.git.development@efficientek.com>
 <9eab0e91e2287186914c0d187162673565af592d.1596056714.git.development@efficientek.com>
 <20200730151454.GA39309@tanuki.pks.im>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::243;
 envelope-from=development@efficientek.com; helo=mail-oi1-x243.google.com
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
X-List-Received-Date: Thu, 30 Jul 2020 20:38:33 -0000

On Thu, 30 Jul 2020 17:14:54 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> >        {
> > -	size += sizeof ("luks_mount ");
> > +	size += grub_strlen (i->modname);
> > +	size += sizeof ("_mount");
> >  	size += grub_strlen (i->uuid);
> >  	size += grub_strlen (i->cipher->cipher->name);
> > -	size += 54;
> > +	/* mode + mode_iv + spaces + offset + sector size + ??? +
> > '\n' + NULL */
> > +	size += 5 + 8 + 5 + 20 + 4 + 16 + 1 + 1;
> 
> Is it expected that the `size` is now bigger than before? This adds up
> to `60` now. It's fine as it is more verbose than it previously has
> been, but a comment in the commit message explaining that the
> different size is intentional would've helped.

Yes it the size is expected to be bigger, I also added a "sector size"
field, which is at most 4 digits and a space.  I added an extra byte
for NULL, but later realized I don't need that and that later commit is
in patch 14.  That should account for the 6 extra bytes.  I'm still not
sure why there's an extra 16 bytes unaccounted for, but I've left it
in.  The requested changes will be in the forth coming patchset.

> >  	if (i->essiv_hash)
> >  	  size += grub_strlen (i->essiv_hash->name);
> >  	size += i->keysize * 2;

