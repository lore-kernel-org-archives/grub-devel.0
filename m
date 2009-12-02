Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NFf5I-0005pk-7U
	for mharc-grub-devel@gnu.org; Tue, 01 Dec 2009 21:36:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NFf5G-0005pX-8j
	for grub-devel@gnu.org; Tue, 01 Dec 2009 21:36:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NFf5E-0005pL-Rv
	for grub-devel@gnu.org; Tue, 01 Dec 2009 21:36:48 -0500
Received: from [199.232.76.173] (port=35203 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NFf5E-0005pI-MP
	for grub-devel@gnu.org; Tue, 01 Dec 2009 21:36:48 -0500
Received: from ey-out-1920.google.com ([74.125.78.144]:39192)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richih.mailinglist@gmail.com>) id 1NFf5E-0004dM-Fb
	for grub-devel@gnu.org; Tue, 01 Dec 2009 21:36:48 -0500
Received: by ey-out-1920.google.com with SMTP id 3so1397128eyh.34
	for <grub-devel@gnu.org>; Tue, 01 Dec 2009 18:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=CNY0Vc2YtCt6+T5gJaWkBWWzVSKsgYWqyc1tp4Xi+Cg=;
	b=fUea7/d/OgO5EcuyAIeud9+zcM168ynTVcOddt88MegDocpE5nz5RF81pDZigZZciZ
	3x4a6it4gVlyhevxLj8kwDhgg+PevDZme93Xh9ODWL+3JV3Onn+JQy3n6sP+AxBgPghE
	gkd2jWRt5+7EJwN2q1ofJL6cOebTi/xqwYywk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=nA+Q0xhtkjPQFGxPh+sWD1S+giUGwK/Dt96xxfvT1fpDFRn1JgWoPlzkrjn+62IMZz
	Ebh96aT0Gqn47SEuBsip2jYZ8tEKW7CfxHQPzGxS9B+NonKK/5H1GNnWmaZ4PbNvf/ky
	jWhyK0eL+q1tL+mtM7M4Gv8ZhLMheYTWtMGIo=
MIME-Version: 1.0
Received: by 10.213.109.156 with SMTP id j28mr6822248ebp.79.1259721406041; 
	Tue, 01 Dec 2009 18:36:46 -0800 (PST)
Date: Wed, 2 Dec 2009 03:36:46 +0100
Message-ID: <2d460de70912011836maee8ab8m58b4c626e6240eb5@mail.gmail.com>
From: Richard Hartmann <richih.mailinglist@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=000e0ce0425eec4eed0479b5be7e
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Fixed some typos
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Dec 2009 02:36:51 -0000

--000e0ce0425eec4eed0479b5be7e
Content-Type: text/plain; charset=UTF-8

Hi all,

please see attached.


Richard

--000e0ce0425eec4eed0479b5be7e
Content-Type: text/x-diff; charset=US-ASCII; name="typos.diff"
Content-Disposition: attachment; filename="typos.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g2phkrl40

PT09IG1vZGlmaWVkIGZpbGUgJ3N0YWdlMi9idWlsdGlucy5jJwotLS0gc3RhZ2UyL2J1aWx0aW5z
LmMJMjAwNi0wMy0yMSAyMDo1MTo1OCArMDAwMAorKysgc3RhZ2UyL2J1aWx0aW5zLmMJMjAwOS0x
Mi0wMiAwMjozMzoxMyArMDAwMApAQCAtMTQ0OCw3ICsxNDQ4LDcgQEAKICAgaGFsdF9mdW5jLAog
ICBCVUlMVElOX0NNRExJTkUgfCBCVUlMVElOX0hFTFBfTElTVCwKICAgImhhbHQgWy0tbm8tYXBt
XSIsCi0gICJIYWx0IHlvdXIgc3lzdGVtLiBJZiBBUE0gaXMgYXZhaWFibGUgb24gaXQsIHR1cm4g
b2ZmIHRoZSBwb3dlciB1c2luZyIKKyAgIkhhbHQgeW91ciBzeXN0ZW0uIElmIEFQTSBpcyBhdmFp
bGFibGUgb24gaXQsIHR1cm4gb2ZmIHRoZSBwb3dlciB1c2luZyIKICAgIiB0aGUgQVBNIEJJT1Ms
IHVubGVzcyB5b3Ugc3BlY2lmeSB0aGUgb3B0aW9uIGAtLW5vLWFwbScuIgogfTsKIApAQCAtMjk1
NCw3ICsyOTU0LDcgQEAKICAgIiBGSUxFIGFzIGEgbmV3IGNvbmZpZyBmaWxlIGFuZCByZXN0YXJ0
cyB0aGUgR1JVQiBTdGFnZSAyLiBJZiB5b3UiCiAgICIgb21pdCB0aGUgYXJndW1lbnQgRklMRSwg
dGhlbiBHUlVCIGp1c3QgdW5sb2NrcyBwcml2aWxlZ2VkIgogICAiIGluc3RydWN0aW9ucy4gIFlv
dSBjYW4gYWxzbyB1c2UgaXQgaW4gdGhlIHNjcmlwdCBzZWN0aW9uLCBpbiIKLSAgIiB3aGljaCBj
YXNlIGl0IHdpbGwgYXNrIGZvciB0aGUgcGFzc3dvcmQsIGJlZm9yZSBjb250aW51ZWluZy4iCisg
ICIgd2hpY2ggY2FzZSBpdCB3aWxsIGFzayBmb3IgdGhlIHBhc3N3b3JkLCBiZWZvcmUgY29udGlu
dWluZy4iCiAgICIgVGhlIG9wdGlvbiAtLW1kNSB0ZWxscyBHUlVCIHRoYXQgUEFTU1dEIGlzIGVu
Y3J5cHRlZCB3aXRoIgogICAiIG1kNWNyeXB0LiIKIH07Cgo=
--000e0ce0425eec4eed0479b5be7e--


