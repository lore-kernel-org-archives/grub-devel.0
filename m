Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qROYy-0008JV-F2
	for mharc-grub-devel@gnu.org; Wed, 02 Aug 2023 22:59:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qROYw-0008JC-3W
 for grub-devel@gnu.org; Wed, 02 Aug 2023 22:59:42 -0400
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qROYu-0003JF-CK
 for grub-devel@gnu.org; Wed, 02 Aug 2023 22:59:41 -0400
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-3a36b52b4a4so362483b6e.1
 for <grub-devel@gnu.org>; Wed, 02 Aug 2023 19:59:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1691031578;
 x=1691636378; 
 h=content-transfer-encoding:mime-version:reply-to:message-id:subject
 :to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=ROvNNLsEcQBDxZY7IOZ646SUoIBgyj2lKBhq0Qi1U7Y=;
 b=5PiHIdVf+scF33GD7s4NvtVjhcIJLCxy2fMPI9mR6vTzeilpgn9HhY7WDD5ACeWjpj
 +Re14eIWl0lrTOUH257D3yFSKJOlbtXk6WRlZfWL08PkBLtqJiDaNBBw18D07XEFA4zo
 uy6cWNVWkPcQu8gnCIpV6xh/6pS1hg4kCj05t/RaWM8XByeEW7zf9uuJPe/uBBWTh2ga
 yClLvrFCHmBO4KvjrEBRYEpH0aPHIwVwT1lMGeLorRYs7toQSOLQhRfoY2OTpFNZsJCE
 MYE8zNCEq0Q+52AgAfEysNFxpxejxzulSKgmE6bPAPfi0AIUbt5z6xL0aVRT3uf77anw
 xw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691031578; x=1691636378;
 h=content-transfer-encoding:mime-version:reply-to:message-id:subject
 :to:from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ROvNNLsEcQBDxZY7IOZ646SUoIBgyj2lKBhq0Qi1U7Y=;
 b=J8mFMKTkUULubw6x+ebIfzZLm3XirvqLxqs2c75pq9QHMXNNjFfdgrE5ZBVSpB+w6G
 18Xf82hmo3b74pJ/C4sznPTlqmww/CwGFhQtd3B7Sy8mPISZ1qazlQxzed3/bJS/xnXD
 BqLvijCQgpTXuJN4iCRtgCr/DXOvL5M2W5pCdqU8l6DPOi8WwsRf7BVKgmS4tTSUEnN9
 qIS/VcdwtSU8hN83zbNBvt91lKtjOfn2L6Ie0XnyT/WmxL3YHZE2P4oERg48oQZhIEdE
 bbKGKErL+UEw/ZrvsGLHMYg1Ssa2zTFcHzoCeFGCd3RoUPSSebSxFWr0hb9l4cKWLrgG
 fZkA==
X-Gm-Message-State: ABy/qLZIdQ8omOKtt/UhcCZercNjYgS1qohjbzQFV3tAuHZW1wj9pipZ
 kfPHCCgvQv0uQJbx97Vq1cf15aQ9cfx9RbPISbI=
X-Google-Smtp-Source: APBJJlGoRm65TEsfrsJ6OcDPvqg6Ur9UPMObDRRSF2NLj3ZMuKl6Tazy2nayrmlSFy8kdXTvVDtNzQ==
X-Received: by 2002:aca:1b02:0:b0:3a2:5d31:b299 with SMTP id
 b2-20020aca1b02000000b003a25d31b299mr11236855oib.28.1691031578555; 
 Wed, 02 Aug 2023 19:59:38 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 w20-20020a0568080d5400b003a74933a1e2sm2582481oik.46.2023.08.02.19.59.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Aug 2023 19:59:38 -0700 (PDT)
Date: Wed, 2 Aug 2023 21:59:29 -0500
From: Glenn Washburn <development@efficientek.com>
To: helpdesk@kernel.org, grub-devel@gnu.org
Subject: Adding grub-devel@gnu.org to lore.kernel.org
Message-ID: <20230802215929.5d911c10@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::235;
 envelope-from=development@efficientek.com; helo=mail-oi1-x235.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 03 Aug 2023 02:59:42 -0000

It would be great to have grub-devel@gnu.org added to lore.kernel.org.
According to the documentation on adding a list to lore, using the
mailman's pipermail archives is undesirable[1]. However, looking at the
GNU mailman's MBOX archives[2], they do not appear to suffer the same
issues. I'm adding this to the list in the event that it is preferable
to solicit personal archives. I have archives back to 2012, so if
anything, earlier archives may be needed. I'll let the crew at lore,
inform us of next steps.

Glenn

[1] https://korg.docs.kernel.org/lore.html#can-we-use-mailman-archives
[2] https://lists.gnu.org/archive/mbox/grub-devel/

