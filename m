Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdbB9-0006Bn-Ac
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2013 02:35:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34905)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VdbB0-00062H-43
	for grub-devel@gnu.org; Tue, 05 Nov 2013 02:35:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VdbAu-0002xs-DQ
	for grub-devel@gnu.org; Tue, 05 Nov 2013 02:35:50 -0500
Received: from mail-qe0-x235.google.com ([2607:f8b0:400d:c02::235]:63041)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VdbAu-0002xV-6r
	for grub-devel@gnu.org; Tue, 05 Nov 2013 02:35:44 -0500
Received: by mail-qe0-f53.google.com with SMTP id cy11so4728437qeb.40
	for <grub-devel@gnu.org>; Mon, 04 Nov 2013 23:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=iFW8SYjrytRxSSyCAly8hatlMrSyURIaPkSJDkCSGyE=;
	b=M4mOhobPgxV5h+A18/GEUpnI9Vw/rZsdWtHZCpHYxiafw/wma73EDzQUnCoYc13fjI
	watviI7b8jKiODNYA1oJd7P7qp/cNVPfDe83livQ9Lk2U0wJwB5ZfjVSxXAWI7ZEYJrp
	HWNc0iT+mRDHw9YoZ/ph3l12+nl1faz9W1Rys=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:cc:content-type;
	bh=iFW8SYjrytRxSSyCAly8hatlMrSyURIaPkSJDkCSGyE=;
	b=nA8QehYAnsZ0wM2n00OIgJChmlk4VErDVk7vLuzFrZbwVVSnw4WeOIFIlC8B8l4HOZ
	m6EfuKSVVrlJmQQ88GJNH8ZkFrdPwnalWozYI5US8Dr4Pr1xa9pGT/jywBWSh9LKPIw7
	VB1UyaIKyeODoH/4Y0Kw1DnNvLqQ2j8ZJ0DZE9eI2ugwbkekcEqr2l2oCa8s2ijnUH7S
	qi9K5ucyV2wQNb5/bDp6W0lSgEgNJFgswMhguCcjEpeXXA27W+IiISxH9IO/xA1/FWpu
	97aJGwmsrp8n48TKZKbwmkUoADWzA7xtOT3m6ht3f5VzAgZWgy9/JSGKDF1kFe9+ji7t
	Kp0A==
X-Gm-Message-State: ALoCoQk33BFptwpjtOUQRhR+Pz16z/9h62gwaUM2sDQAPq8R9gDnQljIuD3iMi9ch6NAal8t07mU
MIME-Version: 1.0
X-Received: by 10.224.37.72 with SMTP id w8mr27391609qad.33.1383636943334;
	Mon, 04 Nov 2013 23:35:43 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.42.79 with HTTP; Mon, 4 Nov 2013 23:35:43 -0800 (PST)
X-Originating-IP: [83.66.220.16]
In-Reply-To: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
References: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
Date: Tue, 5 Nov 2013 09:35:43 +0200
X-Google-Sender-Auth: SZFa2oj4ptpTjKDNCXfN7gQcO5Y
Message-ID: <CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::235
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 05 Nov 2013 07:35:55 -0000

Another slight problem. Updated the GIT repo to latest,
$ gmake clean &&  /autogen.sh --disable-werror && ./configure --disable-werror
$ gmake  =>
/usr/bin/ld: unrecognised emulation mode: elf_i386
Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
gmake[3]: *** [disk.module] Error 1
gmake[3]: Leaving directory `/asp/git/grub/grub-core'

The ./configure file should have detected xkfreebsd, but seems it did
not. What is the command-line syntax I can run for "x$host_kernel" to
make sure that correct platform is detected? $ ./configure only shows:
"GRUB2 will be compiled with following components:
Platform: i386-pc"
Whereas, it might be useful if it also displayed result of O/S check.
If the wrong OS is being detected by config, it might also explain why
I ran into "float/double standalone headers" error previously.

Regards.

