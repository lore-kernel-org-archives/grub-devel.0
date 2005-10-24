Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETqTf-000062-2V
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 20:46:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETqTd-00005x-3V
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:46:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETqTc-00005l-M4
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:46:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETqTc-00005i-HP
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:46:12 -0400
Received: from [72.14.204.195] (helo=qproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETqTc-0007Au-NJ
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:46:12 -0400
Received: by qproxy.gmail.com with SMTP id e14so173278qbc
	for <grub-devel@gnu.org>; Sun, 23 Oct 2005 17:46:11 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:reply-to:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=QB2FhvW/GJ/hW4Na9CxhYkkmZegsUcxKxXCe0u/hWjbpQPGxjHm4BpVuzq9c8HfWco4tFP83wlucNkYKb4SfAlJkC0zwxUoJajObe8sI3g/YLkiiDaDQFykRdVzvu3DKpGOXjymj0uczQbgmLPSYaXNCPlONbcTJBa9NpXXIlaM=
Received: by 10.65.83.9 with SMTP id k9mr252692qbl;
	Sun, 23 Oct 2005 17:46:11 -0700 (PDT)
Received: by 10.65.154.16 with HTTP; Sun, 23 Oct 2005 17:46:11 -0700 (PDT)
Message-ID: <a6265da20510231746q12ed69e9hb184b8342d967881@mail.gmail.com>
Date: Sun, 23 Oct 2005 20:46:11 -0400
From: Dennis Clarke <blastwave@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <3d2f53bc6daac407c746c5984d7424b5@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <6c133058b121311fc4d5992867264a45@penguinppc.org>
	<20051024001926.GD16993@panix.com>
	<3d2f53bc6daac407c746c5984d7424b5@penguinppc.org>
Subject: Re: [PPC] quick test please? device tree path translation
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
X-List-Received-Date: Mon, 24 Oct 2005 00:46:13 -0000

T24gMTAvMjMvMDUsIEhvbGxpcyBCbGFuY2hhcmQgPGhvbGxpc0BwZW5ndWlucHBjLm9yZz4gd3Jv
dGU6Cj4gT24gT2N0IDIzLCAyMDA1LCBhdCA3OjE5IFBNLCBNaWtlIFNtYWxsIHdyb3RlOgo+ID4K
PiA+IFNvIHlvdXIgc2NyaXB0IHNlZW1zIGJldHRlci4KPgo+IEV4Y2VsbGVudCEKPgo+IFRvIGNs
YXJpZnksIHRob3VnaCwgaXQncyBub3QgbXkgc2NyaXB0OiBpdCdzIGZyb20gdGhlIHBwYzY0LXV0
aWxzCj4gcGFja2FnZSAod2hpY2ggSSdtIHRoaW5raW5nIG5lZWRzIHRvIGJlIHJlbmFtZWQpLi4u
IEkganVzdCBhZGRlZCBhCj4gc21hbGwgcGF0Y2ggSSBuZWVkZWQgZm9yIG15IEczIGJlZm9yZSBz
ZW5kaW5nIGl0IHRvIHRoZSBsaXN0Lgo+Cgp5ZWFoIC4uIEkgd2FzIGp1c3QgbG9va2luZyBhdCA6
CgojIS9iaW4vYmFzaAojIENvcHlyaWdodCAoYykgMjAwNCBJbnRlcm5hdGlvbmFsIEJ1c2luZXNz
IE1hY2hpbmVzCiMgQ29tbW9uIFB1YmxpYyBMaWNlbnNlIFZlcnNpb24gMS4wIChzZWUgQ09QWVJJ
R0hUKQoKIwoKYW0gdHJ5aW5nIHRvIGZpZ3VyZSBvdXQgd2hhdCB0aGUgcHJvYmxlbSBpcyA6Cgpb
ZGNsYXJrZUBwcGMgfl0kIGxzIC1sYXAgL2Rldi9oZGMKYnJ3LXJ3LS0tLSAgMSByb290IGRpc2sg
MjIsIDAgT2N0IDIyIDE3OjM5IC9kZXYvaGRjCltkY2xhcmtlQHBwYyB+XSQgLi9vZnBhdGhuYW1l
IC9kZXYvaGRjCjogYmFkIGludGVycHJldGVyOiBObyBzdWNoIGZpbGUgb3IgZGlyZWN0b3J5Cltk
Y2xhcmtlQHBwYyB+XSQKCltkY2xhcmtlQHBwYyB+XSQgd2hpY2ggYmFzaAovYmluL2Jhc2gKCgpE
ZW5uaXMK


