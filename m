Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jhiIz-00081o-VT
	for mharc-grub-devel@gnu.org; Sat, 06 Jun 2020 19:32:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37138)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <petr.vorel@gmail.com>)
 id 1jhiIy-00081T-7T
 for grub-devel@gnu.org; Sat, 06 Jun 2020 19:32:48 -0400
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:42903)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <petr.vorel@gmail.com>)
 id 1jhiIx-0007Hb-J3
 for grub-devel@gnu.org; Sat, 06 Jun 2020 19:32:47 -0400
Received: by mail-wr1-x441.google.com with SMTP id p5so13565848wrw.9
 for <grub-devel@gnu.org>; Sat, 06 Jun 2020 16:32:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=date:from:to:cc:subject:message-id:reply-to:mime-version
 :content-disposition:in-reply-to;
 bh=fF1ygB5RvtjlRPSUhZtMc6J/yzSFyxXeeb2vfevfTi4=;
 b=G47lcIF1N3qBWiEMIYk97DWBrCtOit38sFMZUG89uBETvtBKO3Dp1LSzxUmj/P1gG6
 nsToDsWBk2GqwtvtcYbp4HxF4i0Phu+S7SjzWUfhIJ+l/Ev8udbrkR/D/jQXD9CuHD9y
 OdwB2jsmruNoFFH6Kr6xSMjCTv0xDMco4T1HBVjwMwtVhIlAKP+Yc3BYqWTks154MfWB
 ACzQlwUaN8neTKpxiaobjVE5OSKro9OEw8oYhBGqQbZ28BnMf6q59Iouc7fr4BlYoiM5
 plzKPcKSqcVtz/sUEf3J/K9TZJ7Xak4IOtqh/i6ZKRg9+i5+EKO1uOanhkTGxYy8TRMC
 m1Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:reply-to
 :mime-version:content-disposition:in-reply-to;
 bh=fF1ygB5RvtjlRPSUhZtMc6J/yzSFyxXeeb2vfevfTi4=;
 b=r/M9eFCnJDrtFsndbnXXiiAC5qTBOwzoTFymUPljk5DSGm7ii55HaCDHLpjcjXzz9J
 NbmXx7Bz0Owv07OT0M9VUYQsobDEuRptQVTdswG+7HP5Vnxy2HfOYuPGUZeKBULY688J
 SNxxox2ueWgXAi/sOXohJedSBycYGuKuiRr12hYeB8+7i7/tQbJKcRkdA4v8iSqkTvY6
 n4tg1n8o5jeXnBYjfE/CLb2J6Nz79AYVeA3H/MEqUKaUyZ/VIRO/hGg4/7Wy9l8gswex
 n48lxhWOkXmKsGwwAS2JkfY40YN25Uup/rqWZ0KJGH5imnBdsqITQ8TWsVE1aCcNCSzK
 zFXQ==
X-Gm-Message-State: AOAM532fDNKymSXOMaaRKsC/Va0XBfndLiBpbny2SuRc7F50tFEuNN08
 SbPTmBw/1/uvqvrrdrA2fXI=
X-Google-Smtp-Source: ABdhPJzFg2JD+d9JO48//r87Lq3SV5G11BBMcybJ8b2VyVeoRwQCrfv2hAd/i3iLajq/noDIG9Zksw==
X-Received: by 2002:a05:6000:1146:: with SMTP id
 d6mr16119834wrx.400.1591486363092; 
 Sat, 06 Jun 2020 16:32:43 -0700 (PDT)
Received: from x230 ([62.201.25.198])
 by smtp.gmail.com with ESMTPSA id y132sm12872691wmb.11.2020.06.06.16.32.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 06 Jun 2020 16:32:42 -0700 (PDT)
Date: Sun, 7 Jun 2020 01:32:41 +0200
From: Petr Vorel <petr.vorel@gmail.com>
To: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/4] luks: fix out-of-bounds copy of UUID
Message-ID: <20200606233241.GA1026568@x230>
Reply-To: Petr Vorel <petr.vorel@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f90a0fa3a4d75f0b091d8853de046fab57148d40.1590840835.git.ps@pks.im>
Received-SPF: pass client-ip=2a00:1450:4864:20::441;
 envelope-from=petr.vorel@gmail.com; helo=mail-wr1-x441.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Sat, 06 Jun 2020 23:32:48 -0000

Hi,

Reviewed-by: Petr Vorel <petr.vorel@gmail.com>

Kind regards,
Petr

