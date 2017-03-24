Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crTEq-0006SQ-S6
	for mharc-grub-devel@gnu.org; Fri, 24 Mar 2017 13:43:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35879)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1crTEo-0006SD-Qu
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:42:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1crTEl-00014r-HP
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:42:58 -0400
Received: from mail-lf0-x236.google.com ([2a00:1450:4010:c07::236]:33025)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1crTEl-00014d-AE
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:42:55 -0400
Received: by mail-lf0-x236.google.com with SMTP id h125so3966433lfe.0
	for <grub-devel@gnu.org>; Fri, 24 Mar 2017 10:42:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=alS1fjkXJDDbmhiSUTTsyLetaIpXh8FPyogdgFja7KI=;
	b=Rdfny6cONbpr+WtVZEstFrrTYSjIHgZiy2FSJ7oSCBB+peJibyxvRalSRcvlMRf3E/
	eCkAZoTl620qJ1d/ET3BVXinorNa3Zj3UYzX0fH40SlHut20iyJ43QvWM8mZvunWm3mn
	2yZbk4LrMGYqdkCPZbRF8IMvilgLfSSFj5l5FXA/XwkFwH8EfnNqDxu8Lq1cMxf7YDiY
	mnqtHOiYX1Qz30uGi4zP5wysfvj9HIXT/mDigrMQY0m0gyHeaCyhQF2+gVV7p3q+xvR5
	qxPeH9qbKDV74ycym/qnzHU+eb9PYT4ssq26FgTmPBjH6nOEjpVROg+i+RObj8jILeVm
	yAfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=alS1fjkXJDDbmhiSUTTsyLetaIpXh8FPyogdgFja7KI=;
	b=babHU/i9p9ji9pNQD5aVR7kgV9A1PzRJ+hFBX6iS0bbsvGWij9cCnANImMvEpYKY2n
	V775++eUv1DqMIfgh0Cw8AIwmUyVIFODCtWpKR01s4GO9d6VV3p1lstKE+VGxmZPns7y
	w+sUW+yrAmErY2vLFbwJDqRZYxjFUDPjs/mfsuTZqiLE9ZMpngoRv4fZfdZ7MfTV5X5g
	K9iGGxBLxw8MweKcsVO3uIIXy6pMLsTTpqT2Y0WeryJR6hUX+4OrWUYxkHBZPMDUxqLq
	a40NF0evZcjBw5o5XedN4KUvnqGp4eu+1eGeIrGesgEhkTPR4itMAtT81qgWxgJl5fiI
	xDkg==
X-Gm-Message-State: AFeK/H2okKn9LTXTdb/sHRnEKuXjuLKFS3jCII060jfoYVcf7UtTMD8qbe5NrRwfQNaqAg==
X-Received: by 10.25.149.74 with SMTP id x71mr5253220lfd.100.1490377373656;
	Fri, 24 Mar 2017 10:42:53 -0700 (PDT)
Received: from [192.168.1.6] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id
	r204sm469718lff.57.2017.03.24.10.42.52 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 24 Mar 2017 10:42:52 -0700 (PDT)
Subject: Re: cbfsdisk not found
To: grub-devel@gnu.org
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
	<CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
	<CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
	<CAA91j0UpL5386K=PxxLvL5n9QLfjKLtdTa1YiiaT0-QSHxdRhQ@mail.gmail.com>
	<CAOifn+1Gty=StO881XV+aFXTuzWTr=NXo+AqVJpCsj5bafPyjg@mail.gmail.com>
	<CAOifn+3QQ_ZXsSbfS9XB3Y8GBqTX-dzpHHjvkWjmu2jj0e3ZFQ@mail.gmail.com>
	<CAEaD8JO3_nhinE4cfLYM8vJRSZ141t9syTFKkQn7ZCYtPfLcLg@mail.gmail.com>
	<CAOifn+2XVFQ7G-WurXf-K3oyTZbipUkOVLFfrMmKgjeK9AQRrA@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <3ea263ba-ca33-8548-15d3-878e4bd523bc@gmail.com>
Date: Fri, 24 Mar 2017 20:42:51 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAOifn+2XVFQ7G-WurXf-K3oyTZbipUkOVLFfrMmKgjeK9AQRrA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::236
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
X-List-Received-Date: Fri, 24 Mar 2017 17:43:00 -0000

24.03.2017 20:32, Gailu Singh пишет:
>>> Could you please reference the solution for future users with the same
> problem?
> Sure. Infect I should have detailed it without asking. Sorry for that.
> 
> Solution can be referenced to following thread in coreboot mailing list
> that provide details of memory mapping on the board answered by Adrian
> 
> https://www.coreboot.org/pipermail/coreboot/2017-March/083681.html
> 

Enters FMAP ... I like the

"However, you'd have to know where the FMAP is in order to parse things"

And how should we know this location?

