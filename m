Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muWbj-0000UA-0h
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2021 04:17:55 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49376)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1muWbh-0000Tl-Bi
 for grub-devel@gnu.org; Tue, 07 Dec 2021 04:17:53 -0500
Received: from [2607:f8b0:4864:20::f2f] (port=33318
 helo=mail-qv1-xf2f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1muWbe-0004T7-3N
 for grub-devel@gnu.org; Tue, 07 Dec 2021 04:17:53 -0500
Received: by mail-qv1-xf2f.google.com with SMTP id bu11so12578586qvb.0
 for <grub-devel@gnu.org>; Tue, 07 Dec 2021 01:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=XAeZgKN2Xe14twg3aJrUeMEKZd0upjpATPhLlnyel/A=;
 b=49ag7D0kx5Tv+LBFjfvikQ+yviNSuQiJV4oQRbj3RAFdzzzPDDt3+PPTX7ojZ2kCma
 DiYO2DMlqvo4xvZSMDIePBFxfgGaHH2CvIQnSNJM943StHrHv/GvknV61mDlBc38tNca
 AiDhMrKZaaf39zQaTYNlcS9QqWENQFuB+Hc/u+RMj3lHbVDxexZcH/FON43mqpxxcGDQ
 b9vcXmu9sIE1ho0b6zsL/ZyuHvdvqUZNT6zczwxX79NQWCFxnruS8KNbAztvv2AaMp61
 jb0FmlYqVV26aMizjQoiVEquzJDl6blW1EEI7tm6vuNXAd9wQWJow0Y7FIhhy1+XjfZf
 D4Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=XAeZgKN2Xe14twg3aJrUeMEKZd0upjpATPhLlnyel/A=;
 b=6tTv+YKU3BQ1VlXAgFUTOq85+WOpl+zuhq48WId6oes8VGKGfP3HOj8lHSWYuz6H+3
 g9CxfwQU4bDWqBvOknfK6SR+KXHvGXgHlKHS0SLDdO2+/kEjfRz/BgiGkHJ2gTLQRUr9
 yf4Kiszbdb8BP3VNCME5SNmQ8fvO87noYWJm4N+Z6sYLcLIgwNm0tYy5EMYQmEFWonVz
 PP4UJsqz2vcAk5Oe412Ib+wsu2C+7fmnBYVHrZEaFA7s3vdN6i6yq3RMxpXFNbBWcv+h
 9kuOfQ1Gcve1Rznq/C0NfN2fmCx5x6EdYloLVUqDA6HjxGTK1GEaxg3MglbNKER1BySt
 nwxg==
X-Gm-Message-State: AOAM531EUsRYUgmeFIN7waR3i15THE5pSEx3gL9wHoMQYoVm+kTD6aZM
 bSk0UkFDmxyK3Nu0bhKuCm+IOB9fy4ltoA==
X-Google-Smtp-Source: ABdhPJxBMFas/Ru80HUhzJNf6hFdCFx7xpqJNB5S3NwS9SJLi6KpQGuhZuYBjYh8HTB1KfUFLs7jEw==
X-Received: by 2002:ad4:5d4c:: with SMTP id jk12mr43896031qvb.67.1638868668952; 
 Tue, 07 Dec 2021 01:17:48 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id bi39sm7857111qkb.127.2021.12.07.01.17.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 07 Dec 2021 01:17:48 -0800 (PST)
Date: Tue, 7 Dec 2021 03:17:42 -0600
From: Glenn Washburn <development@efficientek.com>
To: Michael Schierl <schierlm@gmx.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [PATCH v2] misc: Allow selective disabling of debug facility names
Message-ID: <20211207031742.17bd0474@crass-HP-ZBook-15-G2>
In-Reply-To: <9af6034e-e8f4-5fbf-babf-fa4cd9988695@gmx.de>
References: <20211206170312.811318-1-development@efficientek.com>
 <9af6034e-e8f4-5fbf-babf-fa4cd9988695@gmx.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2f.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 07 Dec 2021 09:17:53 -0000

Hi Michael,

Thanks for taking a look at this.

On Mon, 6 Dec 2021 22:01:22 +0100
Michael Schierl <schierlm@gmx.de> wrote:

> 
> Hello Glenn,
> 
> Comments below, note that I did not test the patch so maybe I am missing
> something.
> 
> Am 06.12.2021 um 18:03 schrieb Glenn Washburn:
> 
> >   grub_debug_enabled (const char * condition)
> >   {
> > -  const char *debug;
> > +  const char *debug, *found;
> > +  grub_size_t clen;
> > +  int ret = 0;
> >
> >     debug = grub_env_get ("debug");
> >     if (!debug)
> >       return 0;
> >
> > -  if (grub_strword (debug, "all") || grub_strword (debug, condition))
> > -    return 1;
> > +  if (grub_strword (debug, "all"))
> > +    {
> > +      ret = 1;
> > +      if (debug[3] == '\0')
> > +	return 1;
> 
> maybe move the conditional before the assignment of ret?

I'm understanding you to be suggesting to move the assignment of ret to
after the if statement that follows it. The only point I see is saving
an assignment in the case that debug=all. Is there more to it?

> > +    }
> >
> > -  return 0;
> > +  clen = grub_strlen (condition);
> > +  found = debug;
> > +  while(1)
> > +    {
> > +      found = grub_strstr (found+1, condition);
> 
> Off by one error: in case the condition is the first one in debug, it
> won't be found. And after fixing this...

Yep, this is an issue. It was intentional when I had the code only
running in the case "all" was present, in which case skipping the
condition if its the at the start of $debug is fine because the
condition is already enabled. After changing to run also without "all"
being present, this becomes an issue.

> > +
> > +      if (found == NULL)
> > +	break;
> > +
> > +      /* Found condition is not a whole word, so ignore it */
> > +      if (*(found + clen) != '\0' && *(found + clen) != ','
> > +	 && !grub_isspace (*(found + clen)))
> > +	continue;
> > +
> > +      /*
> > +       * If found condition is prefixed with '-' and the start is on a word
> > +       * boundary, then disable debug. Otherwise, if the start is on a word
> > +       * boundary, enable debug. If neither, ignore.
> > +       */
> > +      if (*(found-1) == '-' && ((found == debug + 1) || (*(found-2) == ','
> > +			       || grub_isspace (*(found-2)))))
> 
> you will read beyond the start of the string here.

Yep, that's why I had the +1 above to account for this.

> > +	ret = 0;
> > +      else if (*(found-1) == ',' || grub_isspace (*(found-1)))
> 
> What about the other separators in grub_iswordseparator besides comma?

I was using grub_iswordseparator in the original patch, but decided
against it this round because the documentation states that separators
are whitespace or comma.

Glenn

