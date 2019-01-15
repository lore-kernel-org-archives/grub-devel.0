Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjTNo-0000Zg-LF
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 13:24:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57304)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gjTNl-0000YB-8N
	for grub-devel@gnu.org; Tue, 15 Jan 2019 13:24:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gjTNk-00045v-HS
	for grub-devel@gnu.org; Tue, 15 Jan 2019 13:24:13 -0500
Received: from mail-it1-x132.google.com ([2607:f8b0:4864:20::132]:53100)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gjTNk-00044a-Ac
	for grub-devel@gnu.org; Tue, 15 Jan 2019 13:24:12 -0500
Received: by mail-it1-x132.google.com with SMTP id g76so6623869itg.2
	for <grub-devel@gnu.org>; Tue, 15 Jan 2019 10:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=IvZYz1tzrw0uE7x1XqC+5wa0JJbs0gJ9L+GcM98Hd2E=;
	b=wAfKNgu0yHme8ZBB+9BC6ooHvzBL8oQVZb7dkSwDI4gR9YLN7m33Lguow7SsvmQkqJ
	5U5RXiWUk6JurpONbVyRrAAY6+2rzqafkMp0noJpFCjWszcwZFYmnEZiJdjceqwQeDd3
	7z1isK1wb5svuK19wiLUGdVzkWORyhAP2Jbt2Uyknk6i07bvaE9gLb8ZTbObJ5I13gRv
	XJ5nbNdYmOLbGx5slpoxgxaT8GWrLpCVKaI4lCYVNTSpARSxsTi2q83Jhs3nfatQXopG
	93t05yZaxeHWpYN6k02Phmb0hGdVmxmzjF/rrT7QaiLlf9okYgC+s3EzB1vohepSL7AJ
	Uu8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=IvZYz1tzrw0uE7x1XqC+5wa0JJbs0gJ9L+GcM98Hd2E=;
	b=oecu9kL59QoEVh1kVljsIFh9dO4yC92hGqJpfNqmOb3WJl89x6jOCuNC86KbYB0JyY
	dW2yJmWvBnDhMp5cR7/15MMcleM/2qpzXRFUk/nTBPCLVnpTwE1H+7pvthgh5rw9A3Wl
	uYcVZno62sXk1WEXuyBlUTTAzpILaTQ94s92ntqcMxNul1w6I8Fag699pGzyF04owm+y
	4DQSSIuiQVFkePm+StOGS4xbHJMTvgGxvltlPZKgRGjv8QAfBStj8axxiCoj7w7A9slW
	vmquHjZXXDYDXL4ozo+rXRPJdZ5vSCxMJ3Cvo+qXWE52aQPe9iw7Sz2GhzdKVQUD1Zep
	hyKg==
X-Gm-Message-State: AJcUukfA62cacVdmrQC0NtWKjq19fZk3b1OxDGhHmk9TAsI7yUq/+ASk
	sNZ4SUxa3Bfe+CHjlUabOVWmzEyhl08jcKdzmq9yJw==
X-Google-Smtp-Source: ALg8bN6PybcZjPwt0ypwomNHXeNPTmu0Cdasegi0AXvQ/i7r0rx3OM/sL+ocNWW24aaYKBMx29gSRjFn8QjKJmFDjWQ=
X-Received: by 2002:a24:69cd:: with SMTP id e196mr3510653itc.161.1547576650931;
	Tue, 15 Jan 2019 10:24:10 -0800 (PST)
MIME-Version: 1.0
References: <20190109141616.GC4954@akamai.com>
	<20190114111305.nzguqe5yyu4ujnb7@tomti.i.net-space.pl>
	<20190114140944.GE30574@akamai.com>
	<CACdnJusQW9YCjaw=abp_P1wxqLYT8c53+7_MPLYCOBZ7B3vxbg@mail.gmail.com>
	<20190115115823.f7mkj4bj6kp7furz@tomti.i.net-space.pl>
In-Reply-To: <20190115115823.f7mkj4bj6kp7furz@tomti.i.net-space.pl>
From: Matthew Garrett <mjg59@google.com>
Date: Tue, 15 Jan 2019 10:23:59 -0800
Message-ID: <CACdnJutMn=KMh8UXPcW1T_hd-GBE5TMw05T7Fvs8AreuAZsinQ@mail.gmail.com>
Subject: Re: TPM/Verifiers testing bug?
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::132
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Jan 2019 18:24:15 -0000

On Tue, Jan 15, 2019 at 3:58 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Jan 14, 2019 at 11:42:21AM -0800, Matthew Garrett wrote:
> > On Mon, Jan 14, 2019 at 6:09 AM 'Max Tottenham' via mjg59
> > <mjg59@google.com> wrote:
> >
> > > I went ahead and did some debugging. Below is a patch that seems to fix
> > > my problem. Although those calls to grub_efi_open_protocol() in the tpm
> > > module should probably check their return value and do something sane if
> > > 0x0 is returned.
> >
> > LGTM.
>
> May I treat this as Reviewed-by: Matthew Garrett <mjg59@google.com>?

Sorry, yes.

