Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oi302-00057y-KB
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2022 20:19:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55576)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <danielzgtg.opensource@gmail.com>)
 id 1oi301-00057q-BI
 for grub-devel@gnu.org; Mon, 10 Oct 2022 20:19:57 -0400
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29]:38485)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <danielzgtg.opensource@gmail.com>)
 id 1oi2zz-0005Ud-Qu
 for grub-devel@gnu.org; Mon, 10 Oct 2022 20:19:57 -0400
Received: by mail-qv1-xf29.google.com with SMTP id de14so8053118qvb.5
 for <grub-devel@gnu.org>; Mon, 10 Oct 2022 17:19:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=EpaY8k0sl/RME4efgjMK5jdY/58OPXbRw7paTqPyDV8=;
 b=OrdfNu6xL2n4PBiEr7EvqO7MRc9yXrNED+SUAS/RIy0+0Z+DoLIDwf2azsx4gHpuNK
 09ChA2+/inykyAINUEf50iKgH2/9jf4838gI8F7dIeJTIAU2plwHcxxBqMLCD7v3RZ4d
 gqUUFX1iSFPIeL9pZsfFHpFmjxDS2Q5QZualJTHiXEpWhW8SN6ILSeghEs1BmsGF4bVD
 YtygrEU+fKU4+3SYxjbkO6hi9x1uXBGXBuUi/+QdoglUZfORYj3yxFYqPseXFSwGhLjn
 3cPOTID73nSQNPLPwqr/aWFuU5cH5rwcOxKNrRWKdfKwkzc7fmbGNPm0Vg2mULAJMykX
 OUag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EpaY8k0sl/RME4efgjMK5jdY/58OPXbRw7paTqPyDV8=;
 b=07WKEVV5lIKPTptVVnGKWvmRgPgWWvczulp1DTAy/LsYmoToKHgYBkRnHoeRWIbA6L
 vccmNfroBQt06/cBfPdVuEd9Pg8mj4ZR16rwnLFy5QqTOxT2xOPGrdh+IlKfDttqG83Z
 AlTKY1e7dh/bVQ9TIVATLKPM7LqIkl2fIr7mb/nAMBFyNyy5LHu+s4doyAbTIXTcaaQR
 5mb/RHObMwArpM0/7mrp4cTxpZ3XY6v/vLWRaBeAxiIyYGRmuGXv8pBA6mFGgdEIZhXR
 KrlGu9gQJHnxj80iqzRyb0zuho69sbwSRH0rrxtxD3kgnVvYxpoM9XZCDSJrQGl/bWMV
 UyGw==
X-Gm-Message-State: ACrzQf34iDXx7VV5ofp2p5eUvE+Fo6kMORr+3ePFmqmQXA1+WzofMjRQ
 buPAP/XrflGGyX/GvwnRJPK25oi/Whs=
X-Google-Smtp-Source: AMsMyM4gBk1q5Q5TUUpc5/n1pgy5PRrJARruA0CP98n9ZGLFxuVGXBQ4w+Yrb7DpwuinOVGEcNegSg==
X-Received: by 2002:a05:6214:d8b:b0:4b2:f6f4:bf5b with SMTP id
 e11-20020a0562140d8b00b004b2f6f4bf5bmr15839754qve.91.1665447594249; 
 Mon, 10 Oct 2022 17:19:54 -0700 (PDT)
Received: from daniel-desktop2.localnet ([76.67.74.208])
 by smtp.gmail.com with ESMTPSA id
 x8-20020a05620a258800b006ce0733caebsm11425387qko.14.2022.10.10.17.19.53
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Oct 2022 17:19:53 -0700 (PDT)
From: Daniel Tang <danielzgtg.opensource@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Re: [PATCH] term: keymapforce command for lack of at_keyboard
Date: Mon, 10 Oct 2022 20:19:47 -0400
Message-ID: <4775265.31r3eYUQgx@daniel-desktop2>
In-Reply-To: <mailman.61.1665417634.29314.grub-devel@gnu.org>
References: <mailman.61.1665417634.29314.grub-devel@gnu.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"
Received-SPF: pass client-ip=2607:f8b0:4864:20::f29;
 envelope-from=danielzgtg.opensource@gmail.com; helo=mail-qv1-xf29.google.com
X-Spam_score_int: 0
X-Spam_score: -0.1
X-Spam_bar: /
X-Spam_report: (-0.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.999, HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 11 Oct 2022 00:19:57 -0000

I tried putting this in EFI and BIOS console code but was met with a bunch of header of linker errors. It involved trying to get the console to name keymap functions or data. I will try coding this again next week or later. This time I'm considering passing the function pointer to `term->getkey`.



