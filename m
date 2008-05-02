Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Js2RE-0003xA-2T
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 17:05:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Js2RB-0003wS-QD
	for grub-devel@gnu.org; Fri, 02 May 2008 17:05:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Js2R9-0003vs-VI
	for grub-devel@gnu.org; Fri, 02 May 2008 17:05:01 -0400
Received: from [199.232.76.173] (port=49061 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Js2R9-0003vp-Tk
	for grub-devel@gnu.org; Fri, 02 May 2008 17:04:59 -0400
Received: from ug-out-1314.google.com ([66.249.92.174])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1Js2R9-0000Iz-D0
	for grub-devel@gnu.org; Fri, 02 May 2008 17:04:59 -0400
Received: by ug-out-1314.google.com with SMTP id a2so139197ugf.48
	for <grub-devel@gnu.org>; Fri, 02 May 2008 14:04:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=GcJh0QtsMwKWtCsfJlKJ0LHOXfTq7az3ZTzME31I1bA=;
	b=PbvnEzBZXXeuEjtV/r6UsfnqrgrE2jtsrQN+U4ff0LHPTa2uI9L8Ifm9JvfX9V9Ytq6H9a7uzsbglW5/YrVK3MvFuWdMICHk9L8aWGfhov53cyGXTtLpZVywD8xmdy1lK3nqZD4hPKUXVEi+/auY97N9RE8UYrTR8Pr6xgzCimw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=v/cKlbrh/BWtwrGP9eLLU4XBTekkuknEMdIe1xoR5/ychGde/7TyKbFZd4mRCpxf4qz7ucvhDXbhDCub2G8SOw+wmbZbwADClieRznsGscXNLxzgvtEXS/cT+rmGE1YNYXTsbgdp7VXu4d/EWktQ8ARLKkE15+1aakB4Kmha7gg=
Received: by 10.67.15.2 with SMTP id s2mr443274ugi.55.1209762297591;
	Fri, 02 May 2008 14:04:57 -0700 (PDT)
Received: by 10.66.225.9 with HTTP; Fri, 2 May 2008 14:04:57 -0700 (PDT)
Message-ID: <9e0cf0bf0805021404k552e6825o738137e7684266f6@mail.gmail.com>
Date: Sat, 3 May 2008 00:04:57 +0300
From: "Alon Bar-Lev" <alon.barlev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <481B7E2B.1090904@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <200805021936.02614.alon.barlev@gmail.com>
	<481B4A3A.5020305@nic.fi>
	<9e0cf0bf0805021017m40aad2ffk954ce2f5a6a475f4@mail.gmail.com>
	<481B57CB.5080702@nic.fi>
	<9e0cf0bf0805021110j678dd775qa9ad3de7a4974ff6@mail.gmail.com>
	<481B5D1B.5000803@nic.fi>
	<9e0cf0bf0805021203s53ac5727s131843ac6d54583@mail.gmail.com>
	<481B6F20.7020908@nic.fi>
	<9e0cf0bf0805021328m3b32d82bm44a90475bc76faf3@mail.gmail.com>
	<481B7E2B.1090904@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH/DRAFT] Support linux boot protocol >= 2.02 long
	command-lines
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 May 2008 21:05:02 -0000

T24gNS8yLzA4LCBWZXNhIErDpMOkc2tlbMOkaW5lbiA8Y2hhYWNAbmljLmZpPiB3cm90ZToKPgo+
ICBOb3cgdGhhdCB5b3Ugc2FpZCBpdC4uLiB0aGVyZSB3YXNuJ3QgcGMgcGFydGl0aW9uIHRhYmxl
IG1vZHVsZSB0aGVyZSA7KQo+Cj4gIGFkZGVkICJwYyIgdG8gbW9kdWxlIGxpc3QgYW5kIHVwZGF0
ZWQgdGhhdCBpbWFnZToKPgo+IGh0dHA6Ly9ub2trYXUubmV0L35jaGFhYy9maWxlcy9ncnViMi9n
cnViMl9leHQyX2Zsb3BweS56aXAKClN1Y2Nlc3MhISEKSSBoYWQgdG8gaW5zbW9kIGxpbnV4LCBi
b290CgpTbyBJIHdpbGwgdHJ5IENWUyBub3cgYW5kIHNlZSBpZiBJIGNhbiBidWlsZCBpdCBteSBz
ZWxmLCBhcyBwYyBtb2R1bGUKd2FzIGxvYWRlZCBhdCBteSBzaWRlLgoKQWxvbi4K


