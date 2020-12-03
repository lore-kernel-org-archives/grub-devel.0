Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkkNm-00031e-4m
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2020 03:54:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47288)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkkNk-000313-EC
 for grub-devel@gnu.org; Thu, 03 Dec 2020 03:54:32 -0500
Received: from mail-il1-x144.google.com ([2607:f8b0:4864:20::144]:37685)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkkNi-0001Jw-Ag
 for grub-devel@gnu.org; Thu, 03 Dec 2020 03:54:32 -0500
Received: by mail-il1-x144.google.com with SMTP id k8so1196014ilr.4
 for <grub-devel@gnu.org>; Thu, 03 Dec 2020 00:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Oox7f9Si9uBTNVp2xsaYnlUfFqHlMDQ+xKQOQ161VQE=;
 b=ipP6KlWuRc2X2InfqrYL+Cecz+FWKY6OmTO8Q5wIHElWRiAe2j0l4dQHGqZvpmiy1f
 IzsReqIdpsDOmjfFEOtGTtM2yMv8Xb0urlYMvnP0eyrCh3nKbvlKjmtkT9GpTYI/Q7Pa
 DwOZDhN/lVzQuvWL1V54djFH1Au5TZUABnQv5t/kNIlheZwvmOHk9Nw+hFfwUXnzzs4r
 s3Q+jNnTE+XlWkDvnXsDaTEoGt5wx1opzPvgjDjnN3+Iuh77ndWfkK3OFQst2kHViEw1
 2zME27FdXV0++9KCAKQ2HA8trsEOvf7PGB0SQ8ZLvioVIO634J11QRhog3rFAscrJKxU
 Lt6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Oox7f9Si9uBTNVp2xsaYnlUfFqHlMDQ+xKQOQ161VQE=;
 b=gPZLlj0r1XNDX+2bWpCnlZRM4oCkgdG/reqscQ0TZ2aOpppr68EPQZ4tPMrhgiCjsw
 6A5gouyZVKa9iV30+dHwWgGlZ2h+cKaCKhUsEf5lf6jxLOcmzrKeZmp0dcUFJibfpOSH
 fS/kxSi0tJUTD1/fokw3HaByZ0+7FrtsJnTW/fuzi8R7VUoeq/9IZDcFLVeN81BruXMY
 iriYx5WIIqByTo8DVKbNXefgjXUHF3gTG+pyDLWyZMHkCHD9cOgIilK2LZBkyuptwDAW
 19M7xE+P3t5aIH5NNaV0lmRSpb0tPY1OmCVfzx3i7Vv9wR+3RIfyRURhunnpJF3WySur
 R0Wg==
X-Gm-Message-State: AOAM530NPrtbxsgb+KzbvZjh4o+NjAHP3gmqqdCQ1OMTNqWjDHaIDh3V
 gGVH7By19Wjl+A9XQSf6AMdOETs0/FQHtw==
X-Google-Smtp-Source: ABdhPJyAD/o9D97RWJaBAJeNv6YhwVRVQ5ySDxphhFQYKrqQcq6qxMFVobwTyrpkaCuVucWrV7qF8w==
X-Received: by 2002:a92:c213:: with SMTP id j19mr2000392ilo.255.1606985668961; 
 Thu, 03 Dec 2020 00:54:28 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id w4sm350931ioa.55.2020.12.03.00.54.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2020 00:54:28 -0800 (PST)
Date: Thu, 3 Dec 2020 02:54:19 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v6 05/12] luks2: grub_cryptodisk_t->total_sectors is the
 max number of device native sectors
Message-ID: <20201203025419.6e58ff9a@crass-HP-ZBook-15-G2>
In-Reply-To: <20201202175646.xwu3o6ya3rmfpgcg@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1606467382.git.development@efficientek.com>
 <45f5d644f4ba7ce635c49528aac7282acbe74081.1606467382.git.development@efficientek.com>
 <20201202175646.xwu3o6ya3rmfpgcg@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::144;
 envelope-from=development@efficientek.com; helo=mail-il1-x144.google.com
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
X-List-Received-Date: Thu, 03 Dec 2020 08:54:32 -0000

On Wed, 2 Dec 2020 18:56:46 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 27, 2020 at 03:03:37AM -0600, Glenn Washburn wrote:
> > We need to convert the sectors from the size of the underlying
> > device to the cryptodisk sector size; segment.size is in bytes
> > which need to be converted to cryptodisk sectors as well. And
> > counter-intuitively, grub_disk_get_size returns the total number of
> > device native sectors.
> 
> Should not we change the name to, e.g., grub_disk_native_sectors()
> then? Could you do that?

Sure, I can do that.

> > Also, removed an empty statement.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Daniel

