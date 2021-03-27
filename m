Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lPxis-0005Ri-32
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2021 21:26:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39442)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aru@arusahni.net>) id 1lPxin-0005Qw-98
 for grub-devel@gnu.org; Fri, 26 Mar 2021 21:26:39 -0400
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:52281)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aru@arusahni.net>) id 1lPxij-0007jp-Mg
 for grub-devel@gnu.org; Fri, 26 Mar 2021 21:26:36 -0400
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id E510A5C00E9
 for <grub-devel@gnu.org>; Fri, 26 Mar 2021 21:26:30 -0400 (EDT)
Received: from imap22 ([10.202.2.72])
 by compute1.internal (MEProxy); Fri, 26 Mar 2021 21:26:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arusahni.net; h=
 mime-version:message-id:in-reply-to:references:date:from:to
 :subject:content-type; s=fm3; bh=U/9oCHFZCYnM8w6o9JXsyP14vPSekHs
 eCo9xtz/X9vc=; b=TIPg5dN/6S8z0K7IcuLwQgSJZalSv1ffZy2iKF1CE7L92Mg
 oI4utg8FNy6HlL+Tub+dUUSbcOusiOpebn7zchfHIAVLkE0OLW5crEi6n+EKO8WL
 lKoY/Mc7ewVGvIoglknqEL7aVLYXTlMY4aoBS5nRiYDi8BYsne6heEC4/e+oQCGu
 Qf0ruwyU65RPBX3fBkUpaacOFp7Jjg96lUrHMlxT6tOfeVj6eCo41rNWiO9MFQ/S
 qqUkcgxR6gUuKH43eW5hl6Eesxu9ILDeiODDxa5C9nFx1e66twl2Qa2OEiGD8uQ9
 hVQj0PU7lIgY9L86Xu6pQ+5VdcbPSGqjgqLuHDQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=U/9oCH
 FZCYnM8w6o9JXsyP14vPSekHseCo9xtz/X9vc=; b=TxqcjepXUqXOCYltvl0f7w
 IIbtdb+r5/pBsy6lOjbp0OLx98txMR4YAaTXt5QYGUAs8AJp+QYDQPeYDhNyMGcQ
 Zb6yEJXmG/nKklV3zuDi+ottKmpGxaRM3LfIgIdsl8cFKQ5RnHWKje0y7coxbGCZ
 oGmWJJz/prfcL8IL67H9B9NL3H1ejpF82e7XZ/qnkUzZO6Az7rcMiFQ7OC+DB3IC
 +zBqV4ujBWZaipSGZW8doMjVILUs8eJ7q53EOqtZEpvlGTVtC8YBfFihAfUcKY5N
 BaWG1BhvzmZGVhB50fJNJCBP/np4n2cm5D9w5aEO2RsCDA5qkgRWUIodvxYatMbg
 ==
X-ME-Sender: <xms:xoleYJw13X20jjxlK3QNgCt7gdTJl9yHGkfoPxqbtnLqskRR6mdscA>
 <xme:xoleYJQXIFFyCVLGrgcWtAc8qljlRc8wH7Be-4imGH5KK0scQoJUVStfJb6hWaTjO
 dcSYGz7GsdRrL1nMZA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduledrudehfedgfeehucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepofgfggfkjghffffhvffutgesthdtredtreertdenucfhrhhomhepfdetrhhu
 ucfurghhnhhifdcuoegrrhhusegrrhhushgrhhhnihdrnhgvtheqnecuggftrfgrthhtvg
 hrnheptdegtdfghfejffevueelfeeiueejveefvefgueejgfevgfdtfeetheejgefhtdfh
 necuffhomhgrihhnpeegtdgrrhhushgrhhhnihdrnhgvthdpgedtghhnuhdrohhrghdpgh
 hnuhdrohhrghenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpegrrhhusegrrhhushgrhhhnihdrnhgvth
X-ME-Proxy: <xmx:xoleYDVaqWtZBZqTguFACBkMe3tZ1BNRa5FnIRI64TFJWWXaNEr7vw>
 <xmx:xoleYLhy5mG9u5Gq9LBMGmBJzB_-XBgLlNubHQYkmpqLOQ7Wnsgg0Q>
 <xmx:xoleYLDsE0haL-HKPiihMiYqOFcKhLdvncFLXnz8g_6pzkpLWpljpA>
 <xmx:xoleYOM3rM3qVmW9apnqwgzrXpaC2BzzvV3tcvj_DURWbsZWfRk2og>
Received: by mailuser.nyi.internal (Postfix, from userid 501)
 id 748B462C0062; Fri, 26 Mar 2021 21:26:30 -0400 (EDT)
X-Mailer: MessagingEngine.com Webmail Interface
User-Agent: Cyrus-JMAP/3.5.0-alpha0-273-g8500d2492d-fm-20210323.002-g8500d249
Mime-Version: 1.0
Message-Id: <e6d31ec5-de3d-4326-a180-09a1e57db011@www.fastmail.com>
In-Reply-To: <20210326170522.dea2tpl7cmheckdg@tomti.i.net-space.pl>
References: <fdfaa6c8-3090-44c9-9748-2d77f482e717@www.fastmail.com>
 <20210326170522.dea2tpl7cmheckdg@tomti.i.net-space.pl>
Date: Fri, 26 Mar 2021 21:26:09 -0400
From: "Aru Sahni" <aru@arusahni.net>
To: "Michael Chang via Grub-devel" <grub-devel@gnu.org>
Subject: Re: [PATCH] Fix user-facing typo with an incorrect use of "it's"
Content-Type: text/plain
Received-SPF: pass client-ip=66.111.4.26; envelope-from=aru@arusahni.net;
 helo=out2-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 27 Mar 2021 01:26:39 -0000

Thank you!

~A

On Fri, Mar 26, 2021, at 1:05 PM, Daniel Kiper wrote:
> On Mon, Mar 22, 2021 at 09:30:40PM -0400, Aru Sahni wrote:
> > This is my first attempted contribution to Grub. Please let me know if I need to
> > make any revisions or updates.
> 
> Except commit message, which I will fix for you, patch LGTM. Thank you.
> 
> > This patch does the following:
> >  - Since the possessive form of "it" is being used, the apostrophe must be
> >    omitted.
> >
> > Signed-off-by: Aru Sahni <aru@arusahni.net <mailto:aru%40arusahni.net>>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com <mailto:daniel.kiper%40oracle.com>>
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <mailto:Grub-devel%40gnu.org>
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 

