Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mCkKa-0003TX-Qs
	for mharc-grub-devel@gnu.org; Sun, 08 Aug 2021 11:03:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60220)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <petr.vorel@gmail.com>)
 id 1mCkKa-0003TJ-0A
 for grub-devel@gnu.org; Sun, 08 Aug 2021 11:03:16 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336]:42522)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <petr.vorel@gmail.com>)
 id 1mCkKY-00085I-0j
 for grub-devel@gnu.org; Sun, 08 Aug 2021 11:03:15 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 e25-20020a05600c4b99b0290253418ba0fbso9653089wmp.1
 for <grub-devel@gnu.org>; Sun, 08 Aug 2021 08:03:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=date:from:to:cc:subject:message-id:reply-to:references:mime-version
 :content-disposition:in-reply-to;
 bh=1r3mo/ybWXatapDePV4Ozl08h9K4/DQzH0FCcY/IvHE=;
 b=j35lQs274xwEdWE4CkHJYgAOd9sZUI7AecGmiqkRpYpMQ6IxuOCiZVjhHzb3pzfLpI
 xLM++q7fNPg7PR4Sy6XkWbKW2sVhiNXhFimMaDhlceSar5TvZwHBRf2Tg9BwrGwX4JXf
 KY8kaqa44EGy1vxweMAeY539gOD8hnLg2HSz6lidp7v8im6f7QcFTJTSXq2D0qw/K0jD
 ZPa6PiJ3TlkbZ3PYPIDLbpBbgmcuAatzA7jKBc/33tQLWXfc8C6HULDy2vE+CEfSQIri
 NJ2Xn1e/xIVrf9CJe5WvBZhYeHXxnWh7+ez85v2W9ZIL3OzQkeNKKeNmB65aWlYXMvvR
 4fRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:reply-to
 :references:mime-version:content-disposition:in-reply-to;
 bh=1r3mo/ybWXatapDePV4Ozl08h9K4/DQzH0FCcY/IvHE=;
 b=uJyoj3IAEijHYsG/N35dGgkAhnhFKig2tm+XfaS8mWoWA8IlB5yt/9J4OHKfWHsWYj
 E3WfWJeg79ytbaguZpqbssxmjsmDVxzZcOwP00eGfxDakq+1IWseT27Ev0qCP8+JuI/r
 8EzYWMfmZitf/8yWFw68aDrFuGrL9iNk9t9EwyZSE7VCdhiQybvY4QEgRR85z/UsWEvL
 DNovdbqRfDZUGCW+w5Hhzvd8KYfULcwhsc8gFEfE4eNEIhdVIReioDNQpl3sYxBK1PWI
 PwGHBUSBtgf3vf7dyd+rjiSVaUcRw3HKPH+QrCvlo5C4vhD+4/NO2QCG+VIqABrItnOg
 l1Tw==
X-Gm-Message-State: AOAM533/TyzF23zMgX61WbejsqHNFZ8nzJjvSajleyT0ezuxr6oxa75L
 x/2qyhJAVkQcQTJ7YtTz3jw=
X-Google-Smtp-Source: ABdhPJzoNVmAeSdi1yGWRYNnLMiUXmdiCskWLDMuxCe2OxQYWcrY3ec8eAzXO7xbJCcizL6Ugsk/mQ==
X-Received: by 2002:a05:600c:218b:: with SMTP id
 e11mr29638215wme.185.1628434991213; 
 Sun, 08 Aug 2021 08:03:11 -0700 (PDT)
Received: from pevik (gw1.ms-free.net. [185.243.124.10])
 by smtp.gmail.com with ESMTPSA id m39sm16856813wms.28.2021.08.08.08.03.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 08 Aug 2021 08:03:10 -0700 (PDT)
Date: Sun, 8 Aug 2021 17:03:02 +0200
From: Petr Vorel <petr.vorel@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Leif Lindholm <leif@nuviainc.com>, agraf@csgraf.de,
 pjones@redhat.com, mjg59@google.com, phcoder@gmail.com,
 Milan Broz <gmazyland@gmail.com>, Dmitry <reagentoo@gmail.com>
Subject: Re: [PATCH v4 1/5] kern: dl: Allow modules under CC0 license
Message-ID: <YQ/yJukcXeAfskg1@pevik>
Reply-To: Petr Vorel <petr.vorel@gmail.com>
References: <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <cover.1628430731.git.ps@pks.im>
 <e0a474cdcc5a1214343b378056b8bd199e4d81d7.1628430731.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e0a474cdcc5a1214343b378056b8bd199e4d81d7.1628430731.git.ps@pks.im>
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=petr.vorel@gmail.com; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 08 Aug 2021 15:03:16 -0000

Hi Patrick,

Reviewed-by: Petr Vorel <petr.vorel@gmail.com>

Kind regards,
Petr

