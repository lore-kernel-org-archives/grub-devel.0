Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Js2dW-000595-QQ
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 17:17:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Js2dU-00055Y-9a
	for grub-devel@gnu.org; Fri, 02 May 2008 17:17:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Js2dS-00052J-N5
	for grub-devel@gnu.org; Fri, 02 May 2008 17:17:43 -0400
Received: from [199.232.76.173] (port=53378 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Js2dS-00051z-Bp
	for grub-devel@gnu.org; Fri, 02 May 2008 17:17:42 -0400
Received: from ug-out-1314.google.com ([66.249.92.174])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1Js2dS-0002Wx-2i
	for grub-devel@gnu.org; Fri, 02 May 2008 17:17:42 -0400
Received: by ug-out-1314.google.com with SMTP id a2so141470ugf.48
	for <grub-devel@gnu.org>; Fri, 02 May 2008 14:17:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Wi2C/jYQvJ9HxVlZTofcwQl2Jicc28en3yB7eiDsJS4=;
	b=O5xiO43kYJdA7eD+3V/GLieH2XI8YXA+Bql1WMs9xc9RUbLvF+rgD35S/YfxMaIxopr2CkIkFYq8fjmWCaBu76frxqiphw85ejfW/3/eUjKbq2YgYcKK7cvy9b2HW4EC8E68UNsSC3cf+bQJ0LAVEaEF18gtajf1IyeFc9mtA9Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=eqCiiDG2eEk9/hMdAWB4EhZGIZdG7blHtHjJLHnEd8vNb2M3W+hrmngCi4HTxYkY4COqgYVVvnEZNAlTOVrzyJusc/1iy1+lJBinBXy5o9vDJCd/ZtUj9QGVwgjGkkEPSwgnaMwDsoRvF79MsI/7HPwkUmpYBQ6GGapWKW6mB8A=
Received: by 10.67.106.13 with SMTP id i13mr461186ugm.49.1209763058873;
	Fri, 02 May 2008 14:17:38 -0700 (PDT)
Received: by 10.66.225.9 with HTTP; Fri, 2 May 2008 14:17:38 -0700 (PDT)
Message-ID: <9e0cf0bf0805021417r3fe53095n7090c07926ea704d@mail.gmail.com>
Date: Sat, 3 May 2008 00:17:38 +0300
From: "Alon Bar-Lev" <alon.barlev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <9e0cf0bf0805021404k552e6825o738137e7684266f6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <200805021936.02614.alon.barlev@gmail.com>
	<9e0cf0bf0805021017m40aad2ffk954ce2f5a6a475f4@mail.gmail.com>
	<481B57CB.5080702@nic.fi>
	<9e0cf0bf0805021110j678dd775qa9ad3de7a4974ff6@mail.gmail.com>
	<481B5D1B.5000803@nic.fi>
	<9e0cf0bf0805021203s53ac5727s131843ac6d54583@mail.gmail.com>
	<481B6F20.7020908@nic.fi>
	<9e0cf0bf0805021328m3b32d82bm44a90475bc76faf3@mail.gmail.com>
	<481B7E2B.1090904@nic.fi>
	<9e0cf0bf0805021404k552e6825o738137e7684266f6@mail.gmail.com>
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
X-List-Received-Date: Fri, 02 May 2008 21:17:44 -0000

T24gNS8zLzA4LCBBbG9uIEJhci1MZXYgPGFsb24uYmFybGV2QGdtYWlsLmNvbT4gd3JvdGU6Cj4g
T24gNS8yLzA4LCBWZXNhIErDpMOkc2tlbMOkaW5lbiA8Y2hhYWNAbmljLmZpPiB3cm90ZToKPiAg
Pgo+Cj4gPiAgTm93IHRoYXQgeW91IHNhaWQgaXQuLi4gdGhlcmUgd2Fzbid0IHBjIHBhcnRpdGlv
biB0YWJsZSBtb2R1bGUgdGhlcmUgOykKPiAgPgo+ICA+ICBhZGRlZCAicGMiIHRvIG1vZHVsZSBs
aXN0IGFuZCB1cGRhdGVkIHRoYXQgaW1hZ2U6Cj4gID4KPiAgPiBodHRwOi8vbm9ra2F1Lm5ldC9+
Y2hhYWMvZmlsZXMvZ3J1YjIvZ3J1YjJfZXh0Ml9mbG9wcHkuemlwCj4KPgo+IFN1Y2Nlc3MhISEK
PiAgSSBoYWQgdG8gaW5zbW9kIGxpbnV4LCBib290Cj4KPiAgU28gSSB3aWxsIHRyeSBDVlMgbm93
IGFuZCBzZWUgaWYgSSBjYW4gYnVpbGQgaXQgbXkgc2VsZiwgYXMgcGMgbW9kdWxlCj4gIHdhcyBs
b2FkZWQgYXQgbXkgc2lkZS4KCk9LLiBDVlMgd29ya3MuCgpBbG9uCg==


