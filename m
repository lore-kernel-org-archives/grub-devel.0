Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIPno-0007go-D6
	for mharc-grub-devel@gnu.org; Mon, 02 Feb 2015 17:49:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60785)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIPnl-0007fI-2F
	for grub-devel@gnu.org; Mon, 02 Feb 2015 17:49:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIPng-0000Su-1L
	for grub-devel@gnu.org; Mon, 02 Feb 2015 17:49:04 -0500
Received: from mail-wg0-f48.google.com ([74.125.82.48]:64378)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIPnf-0000So-RN
	for grub-devel@gnu.org; Mon, 02 Feb 2015 17:48:59 -0500
Received: by mail-wg0-f48.google.com with SMTP id x12so41436675wgg.7
	for <grub-devel@gnu.org>; Mon, 02 Feb 2015 14:48:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=j0nYzu9jqQMi4kw+67vj7eQHB0JQ4DDGRruJ0OxTCCo=;
	b=Uho5rac9DNGONh4rGGXRFzHHRMuwFPMUuv2mPdYjbw5gg2w6S0IVYEnsqBO7fvsg0f
	qgAck3D5qBn7ywItqHzFYvQF3GVAxplCjqdwTTiasLfKoF7Hrz3SDqpTYB4gK/BPP7LL
	fr+z6Pk+aqyIEwFbDNcYnlXlWFNZCKBOr8gzzw/2tbYmT+lFCCli9bPhH3aOT3jBVePZ
	O304srDZbeW6Ogk3uC38ziE5zVgPmy6MxNBK/abhfJ6HOcCSenb3iqV4f3NoMuN9jmDi
	azlDKO8snVyFMyilUK5KJahU0JfDLZV4tTXLTPcJ10L7iI2UPjyr6PuWrU0NJVjiz0Bt
	HoTw==
X-Gm-Message-State: ALoCoQnFdUvsXm+2MO2SIPzX0TcnQhEj4In0Wf5DgTAkKe8GIVY4gHcD5NJZ5VI8BAvxBmomVw+N
X-Received: by 10.194.59.13 with SMTP id v13mr6413225wjq.62.1422917339131;
	Mon, 02 Feb 2015 14:48:59 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by mx.google.com with ESMTPSA id
	bb2sm29834752wjc.43.2015.02.02.14.48.57
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 02 Feb 2015 14:48:58 -0800 (PST)
Date: Mon, 2 Feb 2015 22:48:55 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add a module for retrieving SMBIOS information
Message-ID: <20150202224855.GT4278@bivouac.eciton.net>
References: <87r3u92hln.fsf@gmail.com>
	<20150202200657.GS4278@bivouac.eciton.net>
	<CAEvUa7kneeNQgn9SiJmhOG-mO3Dx+Esnnj1BPfA5cw3rLUVL7A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEvUa7kneeNQgn9SiJmhOG-mO3Dx+Esnnj1BPfA5cw3rLUVL7A@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.48
Cc: Andrei Borzenkov <arvidjaar@gmail.com>, Rajat Jain <rajatjain@juniper.net>,
	Stu Grossman <grossman@juniper.net>, Sanjay Jain <sanjayj@juniper.net>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>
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
X-List-Received-Date: Mon, 02 Feb 2015 22:49:06 -0000

On Mon, Feb 02, 2015 at 05:01:32PM -0500, David Michael wrote:
> >> There was some interest on help-grub about supporting SMBIOS access
> >> upstream.  I've updated the module I wrote a while ago to work with
> >> current GRUB and added documentation.  Is this acceptable to be applied?
> >> Are there any comments or suggestions for improvement?
> >
> > Any particular reason for making it x86-only?
> > Since the code correctly does _not_ scan memory for the tables on any
> > EFI system, this should work without modification on arm/arm64 too.
> 
> It's marked as x86-only mostly because that's all I've tried, and I
> didn't want to accidentally break builds for other configurations.  I
> don't have any ARM hardware for testing the module.  Maybe an emulator
> would suffice; I'll have to look into it.
> 
> Are you able to try the module with an ARM system?  I'd be happy to
> update the patch with your suggested changes if it works.

I have a software model with some dummy tables, and with one
modification (below - one I think will be necessary for amd64 too),
the command seems to be functional.

I'm hoping we'll get around to implementing SMBIOS support for arm64
QEMU shortly, so that these things will be easier for others to
test. Or if you'd be interested, I could show you how to test it on
the ARM Foundation Model.

/
    Leif


diff --git a/grub-core/commands/i386/smbios.c
b/grub-core/commands/i386/smbios.c
index 25f20fe..40dae88 100644
--- a/grub-core/commands/i386/smbios.c
+++ b/grub-core/commands/i386/smbios.c
@@ -164,7 +164,7 @@ grub_smbios_match_entry (const struct
grub_smbios_eps *ep,
                          const grub_uint16_t match,
                          const grub_uint8_t print)
 {
-  grub_uint32_t table_address = ep->intermediate.table_address;
+  grub_addr_t table_address = ep->intermediate.table_address;
   grub_uint16_t table_length = ep->intermediate.table_length;
   grub_uint16_t structures = ep->intermediate.structures;
   grub_uint16_t structure = 0;

