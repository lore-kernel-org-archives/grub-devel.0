Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vgchz-0001ea-F8
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 10:50:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40338)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vgchs-0001bM-C0
	for grub-devel@gnu.org; Wed, 13 Nov 2013 10:50:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vgchm-0007YD-8l
	for grub-devel@gnu.org; Wed, 13 Nov 2013 10:50:16 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:50985)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vgchm-0007Y7-2M
	for grub-devel@gnu.org; Wed, 13 Nov 2013 10:50:10 -0500
Received: by mail-we0-f169.google.com with SMTP id q58so616721wes.28
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 07:50:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=jbkyR8+0KIDb/O2UG2h9CQAKSWJZhKRpW/+ghWSm564=;
	b=TrdaJnUSa4b3b+9wzlQAQDFn0gtTjIuQ8E5ZZXclJsyrEvg9ZQIK6J6h9P5ryp0SIE
	qVu81nzeU5nYq/jBjNUjipAIcqN/jQsZDwBQhElOz6BkrDtwZ6AFzGACalGmQqEfNkM+
	A1omoOLCOv4hPTuqwlXnS1ijiKCjayqBPVtTO4EOjMb730aXnoV417xA7k+E91thKvAf
	WwV3gqCUdaeH+Dse8sbMmt8J5BEY5PAh7gWzzHgSu0J/joqO0HDyQk0tnq915zedccg9
	jblJAuEcsfAhmG13uBxzfeJ1QQ8iq6EyI16/48KzOwHPHehRJGFWWMSAx7z3gNnSTPpM
	NaOw==
X-Gm-Message-State: ALoCoQkJIcMhmnTJv+7mh/raQ4pPJD8oXBA1FOkrjAtZfhsLn0mnlcLZsWXlz9/n7A5W20e6f1FG
X-Received: by 10.180.198.115 with SMTP id jb19mr20945320wic.28.1384357809171; 
	Wed, 13 Nov 2013 07:50:09 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id uc12sm4298513wib.3.2013.11.13.07.50.07
	for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 13 Nov 2013 07:50:08 -0800 (PST)
Date: Wed, 13 Nov 2013 16:50:21 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: ctz[sd]i2
Message-ID: <20131113155021.GW1557@rocoto.smurfnet.nu>
References: <52839DBA.3040709@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52839DBA.3040709@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.169
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 13 Nov 2013 15:50:22 -0000

Hi Vladimir,

On Wed, Nov 13, 2013 at 04:41:46PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Hello, I've seen that you had problems with ctzdi2. Attached patch may help

Thank you.

I've had problems similar to the ones I used to have with __clear_cache
on 32-bit ARM, in that the linker pulled in a libgcc function valid
only when running under Linux.

Since I was not actually using the function, I simply added an empty
dummy one - but having a proper implementation is obviously preferable.

I have been stupidly busy and off sick for the past couple of weeks, so
I have not completed the arm64 Linux loader. Should I simply clean up
what I have (minus the loader) and submit?

Regards,

Leif

