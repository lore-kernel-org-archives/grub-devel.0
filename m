Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UrZR9-00057A-8P
	for mharc-grub-devel@gnu.org; Tue, 25 Jun 2013 16:01:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35326)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1UrZR5-00052V-GI
	for grub-devel@gnu.org; Tue, 25 Jun 2013 16:01:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1UrZR4-0007yY-97
	for grub-devel@gnu.org; Tue, 25 Jun 2013 16:01:55 -0400
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:34983)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1UrZR3-0007yJ-Vj
	for grub-devel@gnu.org; Tue, 25 Jun 2013 16:01:54 -0400
Received: by mail-lb0-f180.google.com with SMTP id o10so1092710lbi.25
	for <grub-devel@gnu.org>; Tue, 25 Jun 2013 13:01:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vanadac.com; s=google;
	h=mime-version:x-originating-ip:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=7P/e6IQFEBBf7aeREartABTApZPRczLoirbjfx2lblw=;
	b=Z90Gmxa150S7CgywPOQUsMYhCVuF6925HS25yfgZqfhiRMl/28Xka577gYAw54XpeT
	m7R2UDdvVxezkFDuuMP+yDNw1mBxkFHYOB6TmX6/VNH4EcIP8My+HFKLr523nGzwqtie
	MuHOYQBdPIvTJU6apOCEK25JnDIUw8x0KxtpE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=mime-version:x-originating-ip:in-reply-to:references:date
	:message-id:subject:from:to:content-type:x-gm-message-state;
	bh=7P/e6IQFEBBf7aeREartABTApZPRczLoirbjfx2lblw=;
	b=bPZJITYJzpnIJvK9LLfyDi54oV4R+1SdnmFdRXCy90jVq6Ibu4vlBp8u5O+nTxlhLS
	eGbyUTe/SOIThgZaB3ZT9JcvdhXIrPJqpWBIrVMadsX4otpqpuAqL/B7RDpqC4+2WGVM
	0YHPC+LPNn6JoOaDCB8a5/V9/xs+wz4l+Tcvrektc0o6Ua32wz9Dxk8bnUEa3LnX5WP4
	BMQ9ObVf8Xlrq+dAdtP3amVliRg6cHhrdDCsXaFo9TElOMnbXxBDBAe/9NZxQsq/vaXD
	+URhkNiJv2bdTEQVMro/nCBokC7S1fcbWKcshxPUnvF3NPNAapMfm4RGyuEEjCQEKe3d
	sfJw==
MIME-Version: 1.0
X-Received: by 10.112.50.236 with SMTP id f12mr642497lbo.15.1372190512003;
	Tue, 25 Jun 2013 13:01:52 -0700 (PDT)
Received: by 10.152.114.8 with HTTP; Tue, 25 Jun 2013 13:01:51 -0700 (PDT)
X-Originating-IP: [99.74.253.20]
In-Reply-To: <alpine.DEB.2.02.1306241839240.8008@salmon-of-wisdom.skyblue-technologies.com>
References: <1371924016.6521.24.camel@mattotaupa>
	<alpine.DEB.2.02.1306241839240.8008@salmon-of-wisdom.skyblue-technologies.com>
Date: Tue, 25 Jun 2013 15:01:51 -0500
Message-ID: <CAPbcu1NHJVv6q-uXm_=_=CjGnd43ebAQtDA-Fc7X6aYg7QT5Vg@mail.gmail.com>
Subject: Re: [RFC] Moving from Bazaar (bzr) to git
From: Darik Horn <dajhorn@vanadac.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-Gm-Message-State: ALoCoQmv8XFgMnLZ2R7oTuOFrjloiqVHblUi0C5N7qC/9x9tbXGlpW3cPNlE9a+KPlIok3hakvbG
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::234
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
X-List-Received-Date: Tue, 25 Jun 2013 20:01:57 -0000

On Mon, Jun 24, 2013 at 9:50 PM, Geoffrey Thomas <gthomas@mokafive.com> wrote:
>
> * A couple of commits (like
> cjwatson@ubuntu.com-20110330103133-rwadssw622rhkogw / b38045f in my import)
> seem to have an empty author name or email, when fast-exported, but a valid
> committer. So I set the author to the committer.

The latest git import helper correctly handles all of these bzr
records.  If you put this file in /usr/local/bin, then you can move
the entire GRUB history from bzr to git without any manual edits:

https://github.com/felipec/git/blob/fc/master/contrib/remote-helpers/git-remote-bzr.py

-- 
Darik Horn <dajhorn@vanadac.com>

