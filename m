Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXBZT-0003dX-VC
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 05:44:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXBZR-0003bx-EJ
	for grub-devel@gnu.org; Tue, 19 Jan 2010 05:44:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXBZM-0003VJ-0V
	for grub-devel@gnu.org; Tue, 19 Jan 2010 05:44:24 -0500
Received: from [199.232.76.173] (port=39984 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXBZL-0003V8-Si
	for grub-devel@gnu.org; Tue, 19 Jan 2010 05:44:19 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:36009)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NXBZL-0005rW-Aq
	for grub-devel@gnu.org; Tue, 19 Jan 2010 05:44:19 -0500
Received: by fxm28 with SMTP id 28so1855216fxm.26
	for <grub-devel@gnu.org>; Tue, 19 Jan 2010 02:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type; bh=KoxiTAzzv72c/BJcTe6cWHtedO7nrP/V1yigDDJGKVE=;
	b=EQQHlzTfaguLharyYWgaTRxMCeFueVEN3iS0UzWXhcT8rk9Tj07cGy/G60EtxxOcCK
	ySaQorlSFPyjkLa6JVv+p2VB8heutISLeYhOtAszVvSvXgS4aRl6qn/X0/8vXA/rBdsD
	EoFKWIrZdknkcB3eqnZ4bYQZwkrTFJrzEFhgk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	b=gkcbh4YPD2NZOO9JRtm9k/B9hZ99ZiVKUxJ9QYd4KrDZid2mFeOpMaPtmmRwB2XH0Z
	Bw76tZKXn4zoQ47fVYmLWqHv1cFzjMmSDC+UxW2D7d0LQGY+Vthbwq8gQ45F85ZHvHMh
	mpR0hbok7+EXShBrsGfA1IpIJbLH4eJpAjY4g=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.187.208 with SMTP id m16mr816311hbh.152.1263897858097; 
	Tue, 19 Jan 2010 02:44:18 -0800 (PST)
In-Reply-To: <1263884334.3380.0.camel@fz.local>
References: <a5d587fb1001181803w1069cf61p5010e3782dc10a2d@mail.gmail.com> 
	<1263884334.3380.0.camel@fz.local>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Tue, 19 Jan 2010 11:43:58 +0100
X-Google-Sender-Auth: fd19adf912615e3d
Message-ID: <a5d587fb1001190243v4fc1e02bxc2d7633fd6d36853@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485f773f4dd4389047d822642
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-mkrescue no longer supports adding extra files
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
X-List-Received-Date: Tue, 19 Jan 2010 10:44:25 -0000

--001485f773f4dd4389047d822642
Content-Type: text/plain; charset=UTF-8

2010/1/19 Felix Zielcke <fzielcke@z-51.de>:
> Am Dienstag, den 19.01.2010, 03:03 +0100 schrieb Michal Suchanek:
>> Hello
>>
>> in the past grub-mkrescue allowed for adding files into the rescue medium.
>>
>> This is no longer supported which I find quite annoying. The rescue
>> image does not support any font and I cannot put any menu on it.
>>
>> It would be nice if the overlay functionality could be restored.
>>
>> Thanks
>>
>> Michal
>
> It still does. It's just not anymore --overlay but SOURCE, i.e.
> grub-mkrescue --output=grub.iso overlay1 overlay2 ...
>

OK

Perhaps I should more carefully read the help text.
And perhaps it can be clearer, too.

Thanks

Michal

--001485f773f4dd4389047d822642
Content-Type: text/plain; charset=US-ASCII; name="grub-mkrescue.send.txt"
Content-Disposition: attachment; filename="grub-mkrescue.send.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g4mk48w40

IyBCYXphYXIgbWVyZ2UgZGlyZWN0aXZlIGZvcm1hdCAyIChCYXphYXIgMC45MCkKIyByZXZpc2lv
bl9pZDogaHJhbXJhY2hAaGVyZXRpYy0yMDEwMDExOTEwNDE1NC12dHBwbzNzZ2hkeGN0ODNwCiMg
dGFyZ2V0X2JyYW5jaDogZmlsZTovLy9zY3JhdGNoL2dydWIyLWJ6ci90cnVuay8KIyB0ZXN0YW1l
bnRfc2hhMTogNDRjYjMxMjQ5OThjMDAzMWNhNjI3NGNkNGMwOWZmY2QwNGMzZDA5MAojIHRpbWVz
dGFtcDogMjAxMC0wMS0xOSAxMTo0MjoxMSArMDEwMAojIGJhc2VfcmV2aXNpb25faWQ6IHJtaEBh
eWJhYnR1LmNvbS0yMDEwMDExODE5NDMzOS1tcTkycHFuNDFrZG0xYWVwCiMgCiMgQmVnaW4gcGF0
Y2gKPT09IG1vZGlmaWVkIGZpbGUgJ3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5pbicKLS0tIHV0aWwvZ3J1
Yi1ta3Jlc2N1ZS5pbgkyMDA5LTEyLTIyIDE3OjIwOjI3ICswMDAwCisrKyB1dGlsL2dydWItbWty
ZXNjdWUuaW4JMjAxMC0wMS0xOSAxMDo0MTo1NCArMDAwMApAQCAtMzcsNyArMzcsNyBAQAogIyBQ
cmludCB0aGUgdXNhZ2UuCiB1c2FnZSAoKSB7CiAgICAgY2F0IDw8RU9GCi1Vc2FnZTogJDAgW09Q
VElPTl0gU09VUkNFLi4uCitVc2FnZTogJDAgLS1vdXRwdXQ9RklMRSBbT1BUSU9OLi4uXSBbU09V
UkNFLi4uXQogTWFrZSBHUlVCIHJlc2N1ZSBpbWFnZS4KIAogICAtaCwgLS1oZWxwICAgICAgICAg
ICAgICBwcmludCB0aGlzIG1lc3NhZ2UgYW5kIGV4aXQKQEAgLTQ1LDcgKzQ1LDkgQEAKICAgLS1t
b2R1bGVzPU1PRFVMRVMgICAgICAgcHJlLWxvYWQgc3BlY2lmaWVkIG1vZHVsZXMgTU9EVUxFUwog
ICAtLW91dHB1dD1GSUxFICAgICAgICAgICBzYXZlIG91dHB1dCBpbiBGSUxFIFtyZXF1aXJlZF0K
IAotJDAgZ2VuZXJhdGVzIGEgYm9vdGFibGUgcmVzY3VlIGltYWdlIHdpdGggc3BlY2lmaWVkIHNv
dXJjZSBmaWxlcyBvciBkaXJlY3Rvcmllcy4KKyAkMCBnZW5lcmF0ZXMgYSBib290YWJsZSBncnVi
IHJlc2N1ZSBpbWFnZS4KKyBBZGRpdGlvbmFsIGZpbGVzIGFuZCBkaXJlY3RvcmllcyB0byBpbmNs
dWRlIGluIHRoZSBpbWFnZSBjYW4gYmUgc3BlY2lmaWVkCisgYXMgc291cmNlcy4KIAogUmVwb3J0
IGJ1Z3MgdG8gPGJ1Zy1ncnViQGdudS5vcmc+LgogRU9GCgojIEJlZ2luIGJ1bmRsZQpJeUJDWVhw
aFlYSWdjbVYyYVhOcGIyNGdZblZ1Wkd4bElIWTBDaU1LUWxwb09URkJXU1pUV2Y5cnJwWUFBWEpm
Z0FBUVZHUC85M3NsCjNncS8vLy93VUFPNmR0M1IzZXRkZTg5dlU4SlJOUUJNbzA4cDRrWnBNeFE5
UU5BR1JwcU1ES0NZVEFVZWhCTk5FYVBVSHFaR2dOR2gKa0RJbWdxZnBUVEU5UEtJZXBwcG9OR2hv
QWFHZ0Fra21wdEpoRDFUMVBReWd5QTJwcG9BQWFBQ1VSVDBwNFRDbnFlZ0UwUFRSRzAxRwpEUkF5
QnBncm9tdnJyRit1SzJPcDRwaGc2OFFLMFdkOW9OanlMS1Z1cFVSRHI4anNhQ3NvUnF5NXoya3Z6
YnhwZlAxclhkdS9Kbm5LCmo2MjAvYTdWSm4zSFJNOTBVdHBtZ2k2eHlpWEpZdjBVUmtPOU5BbFA2
L2J4MEZ5YU1ZcUFMNnA5UHAxRmtMajdWMEZtdXJxZnExeXEKOWlobWFUQzVrSHpxQ0VISU1TREF6
bkpLQnlWRXl4Wkh4ZEVmZGJBVWRuZVFOTmdNOHd2YVdMQ0JBWjdRZXlzcStaejRwR1Q1YTVheQpr
UjdOQ2pIVTRTZnBRMU1aTldDWUZXZVZNNXZJTjRWRGtSeWF6QmUxbGNMUnFsb0drMEhSNjltVENw
YU5UeE90Y2JHUitPTFdDdkZVCmI0bUtweGx1aVl6ckpXcE1yaWtrMFhMQ3o5d3VsR2c5cXhNMGIy
RFVNNHN4RkVBdjRzNkFoV2FlS1JLN0JnRjdjbGk5aWx2bHZ2SmUKcEVLN2IwMGFXMFJTaHlMTk92
RmNRZVFNWXh2d0M0dURwWWhtc1V4ZUE0T0JxQW5OVkNnamxCN25SR01CY2E5R0M3NktrSHBEb2hL
TApCWEJsS1FVcXdpQkNLTzZxSld5YVV5b0c0TzdKVUVSbk5RRk1mbTNiN3diUGpmdStWNGZiY0c0
TnhjWnNNbGxiZzd1VmlCd2E3eTYwCnZPczlhc3poaEU4bmpJYmdMV1BwYWRZNEo3VmhhQm5XaWVK
Q3hzSTVmcE5udW5mSFN1eFQxU1J5UURzV1MxRGtFc0dpTTlSNFFSeWEKT1NNekMyS2hqK3M1MVg1
amgvZ1kzRUk5TjIxb1U3eFpDUmlVY1pmbUhiM0szREZUek05dUFuN1VaR1dHOFY5a2Zla2VYbXRi
RFhOUgpwdlYwc0lNVHFTNmN0OFdxUnZzMUVOeW1yUmIrcEdNcHlIZ1VIY2RLWG00bjBVd3JHMENF
NUJKSXdBZHFvYUEyM09LN3JNV0x4NHBuClQ4dzFsU21UbUZnWE1BOWFXQ09NdTV2ZXNzekp3RUFw
RmxwbjJKT29LQm5Sd3hDWTBYT1NhdjQvazF1bHoyRWhhMXlLc3d3VXJSY0EKUjlKWm0zZ2Z1MUF1
QzVUckppZWxHUUZBUGhsN3NJUkJFd1BsYmxhZzlOcWRXL0hZazZRR1JJYnpScVM5aElKUmlHS2dE
T0pLZ0R4bwpIS1ZOejNvZ0RzQ3lVaFVLSExqNkFjY1F3STA1SGtxSUsrYVJVRnRPd3lzckkyTXlj
UklOZ21uU25GbjVsL2NGeDJSTm5uT1JXQUlnCmN3QmRjODJrZG10QndKcndXRmNZTlFwVkYrSjhy
YTBNbkVHTFNHYnllS2ZPSnJXcHlBMHhvYkdURXFMeTluU0NuSlh4R3F5UkJrQnYKUmRDbXlKM1FF
eGJNT2tCU2g5WUxrdlFYYmpVckkxMmVSc2hXZnZxcGNqWURRSGtnY0JJRllFNC9CSVptZW82ZTlx
aUtQK0YzSkZPRgpDUS8ydXVsZwo=
--001485f773f4dd4389047d822642--


