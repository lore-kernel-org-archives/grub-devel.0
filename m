Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGmIO-0000PF-Dx
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 03:44:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35950)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGmIL-0000NC-8z
	for grub-devel@gnu.org; Wed, 26 Sep 2012 03:44:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGmIK-0003NS-44
	for grub-devel@gnu.org; Wed, 26 Sep 2012 03:44:33 -0400
Received: from mail-gg0-f169.google.com ([209.85.161.169]:36774)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGmIJ-0003MM-Vw
	for grub-devel@gnu.org; Wed, 26 Sep 2012 03:44:32 -0400
Received: by ggnf4 with SMTP id f4so68802ggn.0
	for <grub-devel@gnu.org>; Wed, 26 Sep 2012 00:44:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	bh=4igZU9s5mCcSPCQgKvAy2ks5V1l50zIcFOS5m/dBUzQ=;
	b=Ahk5EgirRpUaz8e7JigOhce7LotRHvBMV+oFXxVHD1jrM31y8YW15/XY9wQNJy4dli
	qHduOgrSCIsnMPrxq7i3uroECQZqQlMAf59E9gg24aqywouGlGRNPUB6tcR4QVMTCRM7
	gkLq9S+njyvwXyhP96kcCaFIxWJzyLIqRdp2F4vVRUFPWZ5DH1+m01uVylj7Aljt7c+L
	+aEtNr/bbNXDfymzm6OIRddSEaRBbOFy3LsL+SViL/dEK/lbhCcLmmZw6tJZ6TeRdxii
	WRYjsmgRH732ZuKB3A6YYXCb9C3RuiKaQyNJrK960e3noaCgzT14Ml2TwHSZb1/0r2M0
	NSeA==
MIME-Version: 1.0
Received: by 10.236.170.106 with SMTP id o70mr19195241yhl.10.1348645471197;
	Wed, 26 Sep 2012 00:44:31 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.100.206.9 with HTTP; Wed, 26 Sep 2012 00:44:31 -0700 (PDT)
In-Reply-To: <20120925215411.GB25791@riva.dynamic.greenend.org.uk>
References: <1348469509-21079-1-git-send-email-mchang@suse.com>
	<506029C8.8000804@kiilerich.com>
	<1348512057.1612.10.camel@opensuse.site>
	<CAOx4COX8hjEBrWgTx8_PO-m9sB-Wy4zf3V8iBWU_nUo=9-913w@mail.gmail.com>
	<20120925215411.GB25791@riva.dynamic.greenend.org.uk>
Date: Wed, 26 Sep 2012 15:44:31 +0800
X-Google-Sender-Auth: BqjtVvLUS9u45Paailr8NFMLuio
Message-ID: <CAOx4COXpV2rpzB90tsX5toOTs3_e6QLE6che7JtTZq4hL-j8oQ@mail.gmail.com>
Subject: Re: [PATCH] suppress error message "/grub2/locale/en.mo.gz not found"
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.161.169
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Sep 2012 07:44:34 -0000

2012/9/26 Colin Watson <cjwatson@ubuntu.com>:
> On Tue, Sep 25, 2012 at 12:46:15PM +0800, Michael Chang wrote:
>> I agree with you. IMHO the problem is it's not emitted directly from
>> gettext module but from common underlying fs level, removing it would
>> lead to other message which is fatal be ignored as well.
>
> That's incorrect; the gettext module is perfectly able to disregard
> errors from lower-level methods that it doesn't care about.

I'd say I'm too careless in understanding how grub2 message logging. I
see grub_error(...) and think it was logged to screen immediately
after that function returns, which is completely wrong.

The error message and number are staging in the buffer and it's up to
the module to use grub_print_error (...) to flush all pending messages
to the screen.  Nevertheless you could stack errors with push|pop,
which is extremely useful as grub2 could be stacked by modules ..

Glad to know one more good and flexible design of grub2. :)

Thanks,
Michael

>
>> Another question is : Is there any other good method offered by grub2
>> to check the files existence that we could test before calling
>> grub_file_open() in gettext.c ? Anybody has good idea on this ?
>
> This is the wrong approach; you should try it and then handle errors,
> not look-before-you-leap.
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

